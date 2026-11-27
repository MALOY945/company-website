export type CustomerProfile = {
  full_name: string;
  phone: string;
  delivery_address: string;
};

export const CUSTOMER_PHONE_PATTERN = /^\+?[0-9\s()-]{10,20}$/;

export const EMPTY_CUSTOMER_PROFILE: CustomerProfile = {
  full_name: '',
  phone: '',
  delivery_address: '',
};
