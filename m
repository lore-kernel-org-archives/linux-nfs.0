Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916467;
	b=1vE6LE/oESDGS5cbKMTVpcAK0ev0kKHSAzN2HdmDJ23G24vN9tm5rWoen78sTzwG9O16
	 8aIyZzKnj8YyukHY2n8i0sIzBmj0zdYmMhzQPniy32YUNnm8j/TfqxeJ3hL9TiSmr84P+
	 WSQvY8W2euyEilEWxqsx4HaABnmId0nkxj8CoUq1YGJ0Z/hkRVzsjhS4RnfePMnEaFhKC
	 xiRxPbgPmoTH93/7rXsY4f8hRtkawBd/De/KSL767wCUU6vLFSOre/7ZivUeYUlSc28hS
	 NfsKpGvuVEKPqxxczb6tURXZkk4CDwLzhZVF1Bofdg97K+kiBnBp4+F257tDanucHhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
	b=qOns5wS5QZlqiB8rlXHNYZtNIkxFvvTP4KrHPNeSE/pPUGyCGrhEP4k/QcElD36qW447
	 Tye/Aw5ygDLmDpcpJcm4dZgPlOCr8DlHcTDcwPt6X9Is8F7q3oIyV+GcpwwHp53Kmv4ch
	 o8A312d4MOTWASmZULQCXwkCHJfyts/ZkZR/C1TduDKAAUcN6rHzJz/2TMwx8zjNy1hnm
	 bQPXxX+d6X2/YmX0ybGIAMaSOU5GTrtTsAqntW18ZhlEV1fldR3hPerlTQbB35AaKINeE
	 zFp2e+LDUR402lv8wQtadCwZS+xfF9LOnMNKKLbJ4jrUQhm5lyq3emNN+eK2YgUApiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umbC3FB6;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F21606A32A
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 01:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F21606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umbC3FB6
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94961d90b79so944938685a.3
        for <linux-nfs@vger.kernel.org>; Sat, 28 Nov 2026 17:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916466; x=1796521266; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
        b=umbC3FB6yB9dvYFg2PDRu+kEavPixCOVOI3y46PkaURQ7sCr2i/C2TwVZQkGyKgG9o
         cSZ7a7WgKCR6z/UKuJRxU1sR51UuI68beLY1WcV4+axck9tIZpAXjSFGh521FbjwBR+V
         V1JRPHSDy9+oJe/PuMa8ftQjhANHC6uQLbEgimyy2KetyUgvhciKm5tSEUTQwO5JOiYc
         t728QUSIZLWEHz/tdXjoG7PQ4eQunYzUcCPYRIHYog6F4ebouV3RibJyHMS7n0M6ur+0
         EViq0Sn+YCBTG6/JbvaQXoqhbuSid7U/XDzfx3GIWQT0UsNKPOwGBElUbxkzzET8nQxf
         cFvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916466; x=1796521266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIVcFHeGl+MOCJLzcAxsH9pbtIY85hp60HmMt8JZG3Y=;
        b=RTCa3QhK06C3RAVTnkqsXCA8rCKRoxf2sbf22OfVLL36HsLaI0VG6GgX8s+oqbXhFF
         L/Xe2XVDkG0m54KQw6T2a72R+XtLRfCB8Vm+p9A9nqxP7ceojKInS4EitH6O+o5phFGT
         rYOqf6qh5rh0JflLDQyk6oav8ra2VpsXUk22y2GSwTvi07Zw7+rOvPmp2hVSMBwEwpHN
         DTP0soFqcMc4iwpC7gIPuXaCPm/BA/xteINI5Z8ltMvxpJBQSelhoCxkthxTXP8Fy8gX
         8bgBqcILVSiRxdfDm3Pu4C3eWRaZT9vGhFMCBT7rj8I66XgrejZ5U0F5bYQukK9zLffs
         zc0w==
X-Forwarded-Encrypted: i=1; AL+hErEzJp5kkmHzxrOUlijcC3ETvpa/I4+Xp+r+yaRj2lbvfRDhBu2DJ31unXWetC3Pk37cFS4B8dzFY6o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tnoQydNKV2BPZn22sB/DSCFTHc2WAFBsA7gMQWpVO6AtJVLJT
	nyvrLxcsOC8Z+nF7IGeK63nAnGx6kW2WX0i4BZk9lSkxB4CEV8d4Vvh0
X-Gm-Gg: AZFdTZd1l8wkYnrb3KU9rxue61SH0+b5NHs7d4i/TiXU8nSr2ZjF9mGCIff/sX6LOLw
	ZxB3qahaSTJXo/PYbihKWIY6GdDxX3dR1ogoEJx9wYJI7ozgNS00J6AQ0vZWxvjBQPzFtjhobuq
	eAF/viZKf5L42NUP7CgHchxsECKOq6ATQck+8Hi5i9uZPvkUnaHGyGGBNBKh5Uz5zl+lpIIKae2
	WHlUAvOftolyUuSLeZpo1oEYES2OTIUdDNMgzdNnErxhikR53fWGojg4nHfR0COG/W780d2hnnQ
	94qz1DCbnX0pT4zDCe9GRe25FA+Ytq44kyLNw4qwlRjBbFzPFTO9z4XKVOXmKYslY6S7PdSWzOv
	zliFWL0WyjcBkWSinalCQn2YYt0kyBHIxypvv8eC5G0e9YxiUkRhUJL2AbQg0i4Daz7iWrcVcPa
	/u5RSty1Cp1K8Lel3pP+IL0Trib/3Wci31fkGSGw9s3H81bkh4bGH+i6/INNvX44LDN4CBSUktB
	nbb7HVpxDXVTzidmY2CO3K0WYtQ/UyqDJYXpHDl479w1/WLyx/ZtgSEoSY8WYiXs3wqFH3torIo
	BXd0wRD+YwcRl0rJbt6tc+B/kQLAADmpoxTl/FGtMTcUiddJxEO1YDKuLQK+F/LCjSCQJBmb0qj
	Wdvpc
X-Received: by 2002:a05:620a:1301:b0:949:3c50:12e with SMTP id af79cd13be357-949ba80e816mr5307892485a.12.1795916466455;
        Sat, 28 Nov 2026 17:41:06 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34d427sm2160447885a.9.2026.11.28.17.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:06 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] exportfs: name open_by_handle_at(2) in the kernel-doc
Date: Sun, 29 Nov 2026 04:41:04 +0300
Message-ID: <20261129014104.57284-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The comment on struct export_operations mentions open_by_handle(2), but
the system call is open_by_handle_at(2).  The same comment block already
uses the right name for @permission and @open, and so does the commit
that introduced this line (a39162f77f49).

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/exportfs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/exportfs.h b/include/linux/exportfs.h
index c835bc64f4fa..78fb7d7a2363 100644
--- a/include/linux/exportfs.h
+++ b/include/linux/exportfs.h
@@ -199,7 +199,7 @@ struct handle_to_path_ctx {
  * @get_parent:     find the parent of a given directory
  * @commit_metadata: commit metadata changes to stable storage
  *
- * Methods for open_by_handle(2) syscall with special kernel file systems:
+ * Methods for open_by_handle_at(2) syscall with special kernel file systems:
  * @permission:     custom permission for opening a file by handle
  * @open:           custom open routine for opening file by handle
  *
-- 
2.43.0

