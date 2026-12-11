Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011616;
	b=likkCgNq/BUNhYm/BP4PsBmrE0qJKhyGcDevOSDeg1xUV4y+zsTmJHY3zcJEE4798CC1
	 Wxmt4w5cV87XZXxhZZEWzNNU5zH15uXMdjxr0hwhoLYVzNDv2RDtbk2aZ76sTlYLECAx2
	 jZnvpRfpLoiRQ60dL9THZBllL1rxSwSPJj7YVsp1uPOBpWVuegR5GsREF37Hu/BHXRz7f
	 QRXfXhaPMSu3bnMj/ncPducBdjTdD5yNxWBIzFyYYGl0mlvaJNSFkv/Hv/+9Rp7iMTG2X
	 /uh1KhXzjNC7j04vnmJXbUzmmrZyTVBy+rW2TovbRIymRdFcgmUb7iEa80zzdTxYYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pTlxwL6PwfSk6T92QDufExfEtFWQ8ZsLCbSCCirNuXI=;
	b=dvXrH/NC3sEVCG9OyGtf3Y2LSKpD78iTh+lrTVWlhkd5C6Mqv6CFVWlLYjHP/gUwwSe1
	 SwgCX61ybtpUtVYqc0BhiTbHp3KZmnTOM6iSLAYJxePawJPVBXxoc2EwEgJOPiNndCCDz
	 ZCdhcZzai5EKosC+jA4DmhbLt7i9qoH5CgDDKND8lXxS1xTNWZoqSnQEgscEgG+enhvbq
	 X3mMoToEw3/d/YN1PmsBUE308kZonMZHcoGTNz8vp9RR4IBwVZQkjEaieHdDlrwodfmLl
	 ErbPEDapDUAKSf4lj0IXMigkCX6F2gs5Na0RoTNkfaom/1nvHHIETP9Z93m4fSwJg+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvAIr3DX;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B4A606A68A
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 17:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B4A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvAIr3DX
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so11637121fa.1
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 09:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011613; x=1797616413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTlxwL6PwfSk6T92QDufExfEtFWQ8ZsLCbSCCirNuXI=;
        b=CvAIr3DXy7ycEDgYowsltMpeYduXokIfaxdEQI7EehHvQwpfga1ivSf/VzPo3c3Aha
         XFHBOf8hjyEdT/sVGsrRRtQM+YCq66c81I9ZIRmqhp6M2soDpJCkupxiegpZI7uFf2l9
         hzJiHwxwkn0lUG3R1no+04S+ahq1T/jB08/QeJcocZ2ffswSPtAmSnz/4rGsjqCTyyJh
         XNlsc7D4LTGzmr2URPNLFpi+XbfftK6yVP7gCwb6e+ww8tlSpvsGAjZVSPMRCYGgsYWn
         JvHJjFfaJe2H0pJSs6UcAJjWciwwj5kWiQFD7fxi7CYx2vxWy8i37Hyb+Y9zXYFdGy9F
         mcUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011613; x=1797616413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTlxwL6PwfSk6T92QDufExfEtFWQ8ZsLCbSCCirNuXI=;
        b=xJc/9gN/8bDd8q/J+NeCuyH5SLo5plRkaoLJ7figjKnsYD9FJwZiP3QHs+Zs4lKlG7
         5/RfMeaLmK7uAUMR1GE6zaX6M/XK9LyeESLbGqNH1lrty8FJORfUujlprAe5Iae1Qunw
         xeUI8OfpcPG13ArugC4MnffxLYposkPOk9lAjOkpiJYzZxoOlHIDg0Gwa8Hop4CXyBwt
         HckWWEV88hSZ+xJEe7CXWK6KcXLGHdQiaD+o0QK9KtZ6Bb+YIfO/+P3kU3ruLZHpovue
         h+DudCiBvQX825rKwjAz4ry1smZxsrRnCm4Hxu++VxsZPaUG03vq9a601+0lNoRLCG4Y
         4vPQ==
X-Gm-Message-State: AB4q+uFmQjT5A1hW7wNGaio6KET+esEF1HD2SQ+0eGWKyMSJKaRaFLVq
	MW5WBT4dnQxuD0s6G1xpn5NNE+3U7R+74pbF7ucz9tzpdg7TG8x848kQg9yOdxOfSu0+fcih
X-Gm-Gg: AZFdTZeLFWoW9O3WT5YmiZ1mz6oFK86DADGkGmqpOXg45WRFC2Xey+nZKrPWx1QFC5F
	EMT7YuF0X0+li70vdcSyHzy5RYBevacRghGlPP39fYar2+d/vVNJruwXrb8JVh9Tr8HVrHpkxij
	z1i9/QwI7RFV7CxJ4+rOu78ZNhrHptUM4RCA9ThWltR+SRdlvLIdjxiGRLD6t9hAYOEgOXuU7kF
	rl4VZG0aJl6xtpLz+gHg1SxqN8tJq45yK+I1tAso80tba4jYqyuDD3B1IhAIPoVA4cmJLtW/f2A
	sFbFo6TT8FFziYpzgZ6yfALcGoj2CM3zynkTPnfEGY7A9O3u0GoCRGtJH6l90PxkNLxCuBixQ9J
	/UbtSqWwBVrr93Wu+FerSOjyfmURboy1KLeG4d/myxZwJkKLk8imajLgA4Ug9Iri3iVR/0OZsQt
	u6LYNUpiBnRunFRo1F0QQiwmkOLSugrYNx2AoSdg5H4/ohIilN8z/j1xupBmMxaxb5owceFevFp
	rX5DsDKaJe+hoZIsbk2fCyiNLNrNchoYGFfIrt+cCTolbGAoP7BQsA7CFvghfLv8YT+Be94jic+
	itQ+7eB1YPHMAvPIat9KXiHZjPf6wCDTkKa935ZA7YVhRUqc
X-Received: by 2002:a05:6512:2305:b0:5bb:7923:207e with SMTP id 2adb3069b0e04-5c50558fc86mr863377e87.52.1797011613033;
        Fri, 11 Dec 2026 09:53:33 -0800 (PST)
Received: from desktp.localdomain ([46.187.51.126])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2932d301dsm6579331fa.38.2026.12.11.09.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:53:32 -0800 (PST)
From: Lemonlsniket <chernovyaroslav228@gmail.com>
To: libtirpc-devel@lists.sourceforge.net
Cc: linux-nfs@vger.kernel.org,
	Lemonlsniket <chernovyaroslav228@gmail.com>
Subject: [PATCH 2/3] configure_ac: move xdr_rpc_gss symb to GSS_SYMBOLS
Date: Fri, 11 Dec 2026 20:53:09 +0300
Message-ID: <20261211175310.490754-3-chernovyaroslav228@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211175310.490754-1-chernovyaroslav228@gmail.com>
References: <20261211175310.490754-1-chernovyaroslav228@gmail.com>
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

xdr_rpc_gss* symbols belong to RPCSEC_GSS, not AUTH_DES
keeping them in DES_SYMBOLS break build with --enable-authdes --disable-gssapi with linker error(symbol not defined), same with --enable-authdes --disable-gssapi

Signed-off-by: Lemonlsniket <chernovyaroslav228@gmail.com>
---
 configure.ac | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/configure.ac b/configure.ac
index b0a1d81..83ffc0a 100644
--- a/configure.ac
+++ b/configure.ac
@@ -112,7 +112,7 @@ AM_CONDITIONAL(SYMVERS, test "x$enable_symvers" = xyes)
 
 # Generate symbol lists for version script
 if test "x$enable_gssapi" = "xyes"; then
-    GSS_SYMBOLS="_svcauth_gss; authgss_create; authgss_create_default; authgss_free_private_data; authgss_get_private_data; authgss_service; gss_log_debug; gss_log_hexdump; gss_log_status; rpc_gss_get_error; rpc_gss_get_mech_info; rpc_gss_get_mechanisms; rpc_gss_get_principal_name; rpc_gss_get_versions; rpc_gss_qop_to_num; rpc_gss_seccreate; rpc_gss_set_callback; rpc_gss_set_defaults; rpc_gss_set_svc_name; rpc_gss_svc_max_data_length;"
+    GSS_SYMBOLS="_svcauth_gss; authgss_create; authgss_create_default; authgss_free_private_data; authgss_get_private_data; authgss_service; gss_log_debug; gss_log_hexdump; gss_log_status; rpc_gss_get_error; rpc_gss_get_mech_info; rpc_gss_get_mechanisms; rpc_gss_get_principal_name; rpc_gss_get_versions; rpc_gss_qop_to_num; rpc_gss_seccreate; rpc_gss_set_callback; rpc_gss_set_defaults; rpc_gss_set_svc_name; rpc_gss_svc_max_data_length; xdr_rpc_gss_cred; xdr_rpc_gss_data; xdr_rpc_gss_init_args; xdr_rpc_gss_init_res;"
 
     GSS_SYMBOLS_031="svcauth_gss_get_principal; svcauth_gss_set_svc_name;"
 else
@@ -121,7 +121,7 @@ else
 fi
 
 if test "x$enable_authdes" = "xyes"; then
-    DES_SYMBOLS="cbc_crypt; ecb_crypt; xdr_authdes_cred; xdr_authdes_verf; xdr_rpc_gss_cred; xdr_rpc_gss_data; xdr_rpc_gss_init_args; xdr_rpc_gss_init_res;"
+    DES_SYMBOLS="cbc_crypt; ecb_crypt; xdr_authdes_cred; xdr_authdes_verf;"
 else
     DES_SYMBOLS=""
 fi
-- 
2.56.1

