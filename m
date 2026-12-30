Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660447;
	b=L2k7y9/DqfDM6KzVd/3/Hc2MGs7mo9CBeNhaGj2vFgsDWP4gJEzlOH9UpB+9F+DywbLt
	 4tRyjj3XT1i/+mf38MyYGLqoQfX12DaTqeR31b7SmkA7zUAzEGbYoye8bx4Ba4GwHuPuf
	 p3kwcMuaGZ9A99bC7CUvoTLQjXd7dsYiZsdDktRue+auNS1Kbq3GzkqTrLX7DcefaxWiZ
	 qkhDEW3/n2oTI8DBtS5p++1daymjoYh/KRjVf41zCMeZrlgtXI62rWQttMGfh+V6xLTf9
	 8jj+LncShZO1lzdokGv3wJ9zYqDmJB001cHdjZAyFJMS0TaubXFUYmYT6anKtqhoqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=y3UIrbuBzeq1qP5MSAHPMluR2ZvFUOd932elrYG2/d8=;
	b=2RiDlcz/XqutI/Zh3p1fe0lAOYKMl7I+O66G9iZNvrS2t38PNOX9ZzG+vwJS5xt2V8J/
	 C3NmMvvAo6En4Ln2js4ZOfAY3a9jo8kU5K/lVzsG/IMtNqzjDLG54FqrPqgdOEbhhMY8q
	 HKZ6RfGYQxVMk0OfMN3MzgfLXnd4a/hT6eHQkCW88y7uczOAPF8UKBwakE5OetwnmGfjj
	 RDycvESIUt245U8XRVs+Z0zhF/sZ73O1Wj4EjbTzmuzYFJP0PKtn03oGzFhLOrN85TdfI
	 z+HCHuR4AWQfLONXR6meDmf9QqlewVGdWEQPNWsx++/HP8t7Y4t0KJMJOBUY/6dm9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syJHBxQY;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCCE606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 19:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCCE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syJHBxQY
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so3097882a91.0
        for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660446; x=1799265246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y3UIrbuBzeq1qP5MSAHPMluR2ZvFUOd932elrYG2/d8=;
        b=syJHBxQYVCYk60roUgH8QApxNjTQGG0QXt3riXKwcQMTGPXn10ovtXEODpDuzkRI0B
         F1Vwr5J9XkHs63tvm/PwxXbnwyaAwXVg0lM0qfKB0Ht2MnZFLixIgr1Mb/Cl/BonPYwO
         OFcolqImxz1o7JEtfce4/+9D3+AaJoDvzaDWLYyBY6xfujzr1rQy/eTCL/H83rEmMGLY
         tGtiN+Psx3PSw4Cs7ArtE6Y7X3SZSxQTTnw9CNtZ/deAdQP+0m39O6HCGlmn0fzsvqFl
         XPwic6uNb46FuRVUc487sXRvPQ9oSoVzjynP0NmfrihaKpJLQyO2wlQxm3baC0aZoP0U
         0O/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660446; x=1799265246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y3UIrbuBzeq1qP5MSAHPMluR2ZvFUOd932elrYG2/d8=;
        b=Kvwj80e8Ow+4Id4FHRfYtyy4eUuMbkikhHalBQKk8Cl80kwUk4AML33i2Wf+sbJLfz
         vifTF0hWODgfzyO7UA7nZv8VpTV7ImXHTQXp1sg8zJXRVUYCsbmyVCmOa3akC3WgFPur
         fX0VFy7P1IyHRYbKGjTlMi7djVtH8K8H7+kFRkCfeeArZExvYqn4LHFV/SzgKbZatwZJ
         7tOHc/HnJxTLdjJYWE4Fgk82fd5UUhmYjQrRYMDM0WESwbJhVFtxNZrplbN1g1rQhimh
         W/V4cFt1p1TPSlUi7Ao796Af48lmocFUVVmNIGk8BqBzqyKlDSqBMxi4zZT+zWdvBHtr
         dB/w==
X-Gm-Message-State: AB4q+uGX4itvullGyFPXwrMCXlb0aiw6AzEAK7boQNSHnz618hgaTpbF
	15bg4/9vlqioDksiuruBBO/7seFHzobdN5v1Cj6P37hw/UI1Yut6bdXqrjKCcQ==
X-Gm-Gg: AZFdTZcL6j6V+bIlCvvKjEjTxhNjrrRHs63yOpjp0LzE303E5U5DBm/aXTQ0YOlkAjg
	4yPjCLDJNhmbx74ieNi4lPbN8QjwOikvNiVOOF24yqXpYVhf9izuZwYpaQ6hNVuwSWQe6ZrzmVY
	Xmnow5dtac+k9f0mIyA1RGaa8gssMiEZwtJLCMlwKWbzEMznEOtGZe/Zq5oxUY+bxCmkuQUCxnU
	WzoMJQ50M4qiNaFYa7NQMJ1v5eo7BDaziOXykUxCtCfxXRZa/tWun0NGDpKIgBE4D/ZUQmQzEkt
	gu+PsZNENxlcZ8ziTZNx58gWz53ygC6FxzthSxEaSDnowj8BkhvwrGIMy8aJnIC0FkMZgdhMxY9
	KD0Wz0xOPThuKcYeu/vE2zQSsusDbPBYG50RnUVJTCAQZSpkg2YObLMJaJCaaGYehDHs/h9rQDA
	S69qqPXNCWnylP4KUh0BUr2Mb28ZpwPvHJg5GQm47jc+2JmTDoyuh8TCkfSzPMvnmQQUwoM5et8
	q4bhbfbCy1D60yCggXguVTGY/3w8oYkPmlRlmAP2wbPMeuojy6lC5knFl0IM+tE6/5Q8zQFMUM9
	liZtfsRHAUj2vSLEjI3O6nkO5iJHgJ4h5RraOZZuwOz0q4NOrg3z0aGT0xwcDQQ2UL5MGtT20zN
	kuOCBhfxGLuuXfwg6mQ1xwDAI6LGKdlZGBnhy1SOccw36cgGAiCaGumkfkRHbic7LK6LHPxCHBq
	E=
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4258 with SMTP id 98e67ed59e1d1-3bcbe524452mr3871583a91.5.1798660446102;
        Wed, 30 Dec 2026 11:54:06 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm3825300a91.16.2026.12.30.11.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:54:05 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: calum.mackay@oracle.com
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH pynfs 0/3] Tests for RPCSEC_GSS version 3
Date: Thu, 31 Dec 2026 05:53:52 +1000
Message-ID: <20261230195355.3264497-1-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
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

This adds tests of the server side of RPCSEC_GSS version 3 (RFC 7861) to
the NFSv4.1 tests. They are for the support in this knfsd series, and need
a server with it:

  [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3

Patch 1 fixes setting up a context for a principal other than the default
one, which the multi-principal tests need. Patch 2 adds version 3 to the
RPC client, and patch 3 adds the tests.

The tests cover version 3 contexts, child handles, LIST, label assertions
and multi-principal authentication. They have their own flag, "gss3", and
are not part of "all". To run them, with a Kerberos ticket for the user:

  ./testserver.py server:/export --maketree --security=krb5i \
      --gss3host='HOST$@REALM' --gss3label=LABEL gss3

--gss3host is a host principal with a key in the client keytab
(KRB5_CLIENT_KTNAME). The server must trust it to assert LABEL, which on
knfsd is set with these auth_rpcgss module parameters:

  gss3_label_policy=2 gss3_trusted_hosts='HOST$@REALM=LABEL'

Without these options the tests that need them are reported as
unsupported.

Where the RFC does not say which error to return, the tests expect what
knfsd returns.

All 25 tests pass against two servers running the series, with krb5i and
krb5p.

AI was used to prepare, test and review these patches. Claude Opus 5.6.

Ronnie Sahlberg (3):
  rpc: fix AuthGss.init_cred() with a source
  rpc: add client support for RPCSEC_GSS version 3
  nfs4.1: add tests for RPCSEC_GSS version 3

 nfs4.1/server41tests/__init__.py |   1 +
 nfs4.1/server41tests/st_gss3.py  | 533 +++++++++++++++++++++++++++++++
 nfs4.1/testserver.py             |   5 +
 rpc/gss.x                        |  78 ++++-
 rpc/rpc.x                        |   6 +-
 rpc/security.py                  |  88 ++++-
 6 files changed, 701 insertions(+), 10 deletions(-)
 create mode 100644 nfs4.1/server41tests/st_gss3.py


base-commit: cd4701827a8261fedbfb4c6e39029fb9671321a6
-- 
2.56.0

