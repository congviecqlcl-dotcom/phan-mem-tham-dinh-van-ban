
create or replace function public.refresh_lot_balance_assessment(p_assessment_id uuid)
returns jsonb
language plpgsql
security invoker
set search_path = public
as $$
declare
  v public.lot_balance_assessments%rowtype;
  v_missing jsonb := '[]'::jsonb;
  v_closing numeric;
  v_result text;
  v_explanation text;
begin
  select * into v
  from public.lot_balance_assessments
  where id = p_assessment_id
  for update;

  if not found then
    return jsonb_build_object('ok', false, 'error', 'Không tìm thấy bản kiểm tra cân đối lô.');
  end if;

  if v.lot_code is null or btrim(v.lot_code) = '' then
    v_missing := v_missing || jsonb_build_array('Mã lô chưa được xác định bằng chứng cứ');
  end if;
  if v.period_start is null or v.period_end is null or v.period_start > v.period_end then
    v_missing := v_missing || jsonb_build_array('Khoảng thời gian kiểm tra chưa hợp lệ hoặc chưa đầy đủ');
  end if;
  if v.opening_quantity is null then
    v_missing := v_missing || jsonb_build_array('Tồn đầu kỳ theo lô');
  end if;
  if v.received_quantity is null then
    v_missing := v_missing || jsonb_build_array('Lượng nhập theo lô trong kỳ');
  end if;
  if v.sold_quantity is null then
    v_missing := v_missing || jsonb_build_array('Lượng bán theo lô trong kỳ');
  end if;
  if v.documented_loss_quantity is null then
    v_missing := v_missing || jsonb_build_array('Hao hụt có chứng từ theo lô trong kỳ');
  end if;
  if v.unit is null or btrim(v.unit) = '' then
    v_missing := v_missing || jsonb_build_array('Đơn vị tính chuẩn, thống nhất');
  end if;
  if coalesce(v.opening_quantity, 0) < 0
     or coalesce(v.received_quantity, 0) < 0
     or coalesce(v.sold_quantity, 0) < 0
     or coalesce(v.documented_loss_quantity, 0) < 0 then
    v_missing := v_missing || jsonb_build_array('Xác minh số lượng âm hoặc dữ liệu nhập sai');
  end if;

  if jsonb_array_length(v_missing) > 0 then
    v_result := 'CHUA_DU_CAN_CU';
    v_closing := null;
    v_explanation := 'Chưa tính tồn cuối vì thiếu hoặc chưa hợp lệ dữ liệu đầu vào. Không tự giả định tồn đầu bằng 0, không quy đổi đơn vị khi chưa có căn cứ, và không suy ra mã lô từ tên hàng hoặc hóa đơn.';
  else
    v_closing := v.opening_quantity + v.received_quantity - v.sold_quantity - v.documented_loss_quantity;
    if v_closing < 0 then
      v_result := 'CAN_XAC_MINH';
      v_explanation := 'Phép tính cho tồn cuối âm. Đây là dấu hiệu cần xác minh dữ liệu, phạm vi kỳ, liên kết lô, đơn vị và giao dịch; không tự động kết luận vi phạm hoặc hồ sơ không đạt.';
    else
      v_result := 'DAT';
      v_explanation := 'Đã tính được cân đối số học theo dữ liệu đầu vào đã cung cấp: tồn đầu + nhập - bán - hao hụt có chứng từ. Kết quả DAT chỉ xác nhận phép tính thực hiện được, không chứng minh tính xác thực của chứng từ, tính đầy đủ của giao dịch, điều kiện bảo quản hoặc an toàn thực phẩm.';
    end if;
  end if;

  update public.lot_balance_assessments
  set result = v_result,
      calculated_closing_quantity = v_closing,
      missing_inputs = v_missing,
      explanation_vi = v_explanation
  where id = p_assessment_id;

  return jsonb_build_object(
    'ok', true,
    'assessment_id', p_assessment_id,
    'result', v_result,
    'calculated_closing_quantity', v_closing,
    'unit', v.unit,
    'missing_inputs', v_missing,
    'explanation_vi', v_explanation
  );
end;
$$;

revoke all on function public.refresh_lot_balance_assessment(uuid) from public;
