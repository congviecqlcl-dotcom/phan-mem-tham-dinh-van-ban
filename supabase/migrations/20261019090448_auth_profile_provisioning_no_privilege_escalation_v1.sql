
CREATE OR REPLACE FUNCTION public.handle_new_auth_user_profile()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
  INSERT INTO public.app_users (user_id, display_name, is_active)
  VALUES (
    NEW.id,
    COALESCE(
      NULLIF(NEW.raw_user_meta_data ->> 'full_name', ''),
      NULLIF(NEW.raw_user_meta_data ->> 'name', ''),
      NULLIF(NEW.email, '')
    ),
    false
  )
  ON CONFLICT (user_id) DO NOTHING;

  RETURN NEW;
END;
$$;

REVOKE ALL ON FUNCTION public.handle_new_auth_user_profile() FROM PUBLIC, anon, authenticated;

DROP TRIGGER IF EXISTS on_auth_user_profile_created ON auth.users;
CREATE TRIGGER on_auth_user_profile_created
AFTER INSERT ON auth.users
FOR EACH ROW EXECUTE FUNCTION public.handle_new_auth_user_profile();

-- Existing accounts get inactive profiles only. This grants no application role.
INSERT INTO public.app_users (user_id, display_name, is_active)
SELECT
  u.id,
  COALESCE(
    NULLIF(u.raw_user_meta_data ->> 'full_name', ''),
    NULLIF(u.raw_user_meta_data ->> 'name', ''),
    NULLIF(u.email, '')
  ),
  false
FROM auth.users u
ON CONFLICT (user_id) DO NOTHING;

COMMENT ON FUNCTION public.handle_new_auth_user_profile() IS
  'Tạo hồ sơ ứng dụng ở trạng thái chưa kích hoạt khi có tài khoản Auth mới; tuyệt đối không tự gán vai trò nghiệp vụ.';
