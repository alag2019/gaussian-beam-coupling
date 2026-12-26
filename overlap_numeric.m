function eta = overlap_numeric(E1,E2)
%OVERLAP_NUMERIC  Overlap of two sampled fields on the same uniform grid.
%   Use it when one field comes from a mode solver rather than a Gaussian.
eta = abs(sum(conj(E1(:)).*E2(:)))^2/(sum(abs(E1(:)).^2)*sum(abs(E2(:)).^2));
end
