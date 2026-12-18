function img = ZhangSuen_thinning(img)

    img = logical(img);
    changing1 = 1;
    changing2 = 1;

    while changing1 || changing2

        [r, c] = find(img);
        remove = false(size(r));
        for k = 1:length(r)
            P = neighbours(img, r(k), c(k));
            A = transitions(P); B = sum(P);
            if B>=2 && B<=6 && A==1 && P(1)*P(3)*P(5)==0 && P(3)*P(5)*P(7)==0
                remove(k) = true;
            end
        end
        img(sub2ind(size(img), r(remove), c(remove))) = false;
        changing1 = any(remove);
        [r, c] = find(img);
        remove = false(size(r));
        for k = 1:length(r)
            P = neighbours(img, r(k), c(k));
            A = transitions(P); B = sum(P);
            if B>=2 && B<=6 && A==1 && P(1)*P(3)*P(7)==0 && P(1)*P(5)*P(7)==0
                remove(k) = true;
            end
        end
        img(sub2ind(size(img), r(remove), c(remove))) = false;
        changing2 = any(remove);

    end
end

function P = neighbours(img, i, j)
    [R,C] = size(img);
    i1=max(i-1,1); i2=min(i+1,R); j1=max(j-1,1); j2=min(j+1,C);
    P = double([img(i1,j), img(i1,j2), img(i,j2), img(i2,j2), ...
                img(i2,j), img(i2,j1), img(i,j1), img(i1,j1)]);
end

function A = transitions(P)
    Pc = [P, P(1)];
    A = sum(Pc(1:end-1)==0 & Pc(2:end)==1);
end
