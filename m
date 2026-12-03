Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287288;
	b=PoHHFEZ4lfeGGjY0iIRqvzrAUphSKGxtrJMhZtbWqLSdZuQgjp420ZQ8BhqAat38H2xe
	 6oxgFtVZ7owm5DBXdyuYQ8WCs+iTiddj0tDA17rtr3kqBLZOR+CAA/oSo5x2OIFRc/JTD
	 YDDd8JHHTh27JoLJH+ZbgPApis0qXCs6uq/0pSnmBwMbqxAt5a65VwsNBRsE41fL277AR
	 ac6F8g44ZUy7cH2PqnNR5XlMmO8TRCdmn7Ju8bM5GyXlfwhI6xK49GlIzMstCn5g7j1DL
	 +5Vs09BEq9tEoLcYuY59DlecBV52Iy1/uqvBGzyusYWVaIAqd6uTQw2D7BfrIOTNnQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tgQV1MCfiRZC4NZbaXOx9Mi6gwbiysAeLPNmBojR+xk=;
	b=UMUEUjFlfyYvlxfvruiF0tIbRocg9BHXWoNiCCa28tAZ9E+q7k8GG4NEde97ZW45xLpJ
	 gJJHoDqJwyfWCvfUydV8zxFej/PGiFarACGRqDRNqXIsb5f6643jrkWvGiLNEaa6TsEYA
	 ZmGIvLlCYr9JbnITr0+jWTPypzWcQFB6rVeQwLblKPWcCoFgDG7uaA37FrAmiurE95H0g
	 TX7BVEtFfOzjzPf4PUuj+m4GDVC7iwRQrKAOYGOVbrIN/zZ6Jt7TGw2GwbL37Tdm8CMGO
	 8Bl7uqdxDEoKGGCBrcPg9AU7AGpJW6QrXjL5HJuG05w/p83jUU2jebHMUQhsl+Khh1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aLWEW5WB;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDDF606A322
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 08:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDDF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aLWEW5WB
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so145442055e9.2
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 00:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287287; x=1796892087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgQV1MCfiRZC4NZbaXOx9Mi6gwbiysAeLPNmBojR+xk=;
        b=aLWEW5WBXatWnvILbjFaDJ0wTBhjPY7UEy2jFqpC+sP3GLeGSNdABqbe2HrPAiquJv
         ka+GCpii5k2rR7gW7o99O7izZfcXzPhV32ZEZOTrRodhUgi+WUt13/mB8XzQpZV+XuFf
         pydPChciEPlBrNxT+lV/LXnLNaVcwLF/7Wrrq4IsY68unoBsSR92+ThBOApGaR06y0zw
         6AgnpZi8CUWmwBcXTGlasWkuTdERkW8alzo/oYu1Y44yhcMBeZtLtOpi9IWj3XPaaH0B
         kYjUqYzfanByFZx1PXb1RlwizO0/dwjOAfy3/ouETRkioI9yWk/dBL9aEzi41IXP+Lf5
         SCiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287287; x=1796892087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgQV1MCfiRZC4NZbaXOx9Mi6gwbiysAeLPNmBojR+xk=;
        b=rkoNdztuQ7gUTgCA+RUGgOYY/qCUFBghn1fqq7hj9w9jqGpqAU7lU2T+ykzpIx1djF
         ZPqSbS8Tvzoh07MySsdlIFY3cy/6MOdEK77z2eDDjX82xrDyM4dbIj/EqWJjUmWhhgys
         OQGdFVl2UM53Xz/aKJUFsLT2NNYO6cNwwfyZYPrApX2VWPGsXQ9QsN7946TqkqyTj7qO
         8wWrJxAroC/4WBHUFSkLcn+WvV5bhtZDy+hsvDIoif3arF1xS3ZXtSzGMDxRNe6kCXAm
         rUje/NrZY/PirLz+xAzJ1+sx27sykYukGt04wMkBE8e5QG0+7x8KkMwUDQVzlyBVGvfw
         rBXg==
X-Gm-Message-State: APuU4Z+zmcpf5X+4JTu1OLAZ2jibSHIza8Mx4Fd6Ff3ULj1vB2asX1nX
	UXTyj9MkDxMf4G48KmUnzcelk3druaLkfXd2xbU1TVmEps5scuxvLgw14b1I+Q==
X-Gm-Gg: AZFdTZeiWfBkrtVD74XetBdHTdmmnfzpByHVxE7EkXqe1FThN2Bls9Ebw2uYLzP3Cfm
	eraVcz8dC3QzSUHA35UFHokw564YoFEnDimJz83d2Zzy80juxUhWkRt6ZZPQyfD5yc+4Dj6Jmq+
	ui0SeDfi0FjDbN2yeZDxNzLR5aj6fZKaCjtrg1ZqsI9UEHkngH+UDgde051MlZPKUfKlESOndYs
	09VZSGJpS6qcrIJgmr3j8cWHND2FCzj16dShFE/dCN/rx0DSWe/yRYWMa7T5mQh0xEYGu8WsFFZ
	rWVxaC1Bdw6pC2cNsV5DRo01XhWtMReMzuN03Rr/SknGkmD58lH6Zr/yX3N3sqxG8Bogthrt47X
	PUjRXbn5mHT2Ajm1lNJf+5AF79p/kduCSHkI+cfeHlA38br367F1a4uu83ysow8RMnLsP6IQnUk
	QcujI3nriA01bq7cscpYv4GHh3ErD3CzAkcpehZLbxt9ceRjv0KLVYIzSAq2b63kWTB3tioedcU
	gnG5LScSyRrt3Ylcikl8ER4oxGda5CSyCOEhvjGtc/VDOYZgIWnpPdmj/O3J1315FpetxFtgk9U
	rKhpZo1h4ab4E6KU3xNwWZ9LjtOQxiFPI0+0fPgFdPCeSYBk4ebnnIxYag==
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr871938295e9.20.1796287286452;
        Thu, 03 Dec 2026 00:41:26 -0800 (PST)
Received: from rbta-msk-lt-302690.astralinux.ru ([89.107.11.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm446695765e9.0.2026.12.03.00.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:41:26 -0800 (PST)
From: Alexandra Diupina <dyupina99999@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Alexandra Diupina <dyupina99999@gmail.com>
Subject: [PATCH] blkmapd: fix NULL dereference in bl_add_disk
Date: Thu,  3 Dec 2026 11:41:06 +0300
Message-Id: <20261203084106.10463-1-dyupina99999@gmail.com>
X-Mailer: git-send-email 2.30.2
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

Check serial and disk->serial for NULL before comparing
to prevent NULL pointer dereferencing.

Fixes: 6b9d7ab4 ("blkmapd: Add complex block layout discovery and mapping daemon")

Signed-off-by: Alexandra Diupina <dyupina99999@gmail.com>
---
 utils/blkmapd/device-discovery.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/utils/blkmapd/device-discovery.c b/utils/blkmapd/device-discovery.c
index a565fdbd..221b14c5 100644
--- a/utils/blkmapd/device-discovery.c
+++ b/utils/blkmapd/device-discovery.c
@@ -179,7 +179,8 @@ static void bl_add_disk(char *filepath)
 		/* Already scanned or a partition?
 		 * XXX: if released each time, maybe not need to compare
 		 */
-		if ((serial->len == disk->serial->len) &&
+		if (serial && disk->serial &&
+			(serial->len == disk->serial->len) &&
 		    !memcmp(serial->data, disk->serial->data, serial->len)) {
 			diskpath = bl_get_path(filepath, disk->paths);
 			break;
-- 
2.30.2

