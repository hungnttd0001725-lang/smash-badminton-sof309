from typing import List, Optional
from pydantic import BaseModel, ConfigDict, Field  # type: ignore

class ProductSpecs(BaseModel):
    weight: str = Field(description="Trong luong vot, vi du 3U hoac 4U")
    balance: str = Field(description="Diem can bang dau vot")
    max_tension_lbs: int = Field(ge=18, le=35, description="Muc cang cuoc toi da (lbs)")

class BadmintonProduct(BaseModel):
    model_config = ConfigDict(populate_by_name=True)

    product_id: int = Field(alias="id")
    product_name: str = Field(min_length=2, max_length=150)
    price: int = Field(ge=0, description="Gia ban niem yet VND")
    description: Optional[str] = Field(default=None, description="Mo ta chi tiet san pham")
    is_in_stock: bool = Field(default=True)
    specs: ProductSpecs
    tags: List[str] = Field(default_factory=list)
