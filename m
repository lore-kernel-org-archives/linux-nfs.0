Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600789;
	b=rJgrUr4x2zJeXtPQRRPbkvV7wJ/tyY0sEb0vLXrr3n5UENYpjs3/E+KKr9IPO250bLR6
	 lDbik7CoZhiyAoxQUCFGoPSae3RERYtivtikzcoCvWHVZMZaA0YP31OPSqFDCGI3+/S+k
	 cneA3bXCjNzznrfYzO7yWGubAm5+uLCGDLgWP8s7xdV5Q1cyS3lqDzldcihz++x9kbALd
	 wpU47u2tMC7jXJNb9TIlSLqPo1hXojwjQRrBA2ynv8FDeeCFXb9HXuk4ncX6YJr2AuVKw
	 ZTMojhkvVTHrQGrrTKp5+MVYVT25j3o/qKETFoOvc9QfRboUiScG02MLtWQVIK/5rOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RiLZK1qrun27m4KPYDbMkyMzvq88FlWwxTbjU50RhCc=;
	b=GOhdw1gpQvmZfvRzVxSaYiEH5icQjJh+tbhomd5Q6nGGfMtXgv+Jsz59KTgZLADqILyR
	 5qpydhWXdWLDbXpR4GOOcmwIFHKQIEh7n/FMU8s/8/i2pbbgyScytEYq36EHbCC8r20D/
	 Mc1mHjGC9o7PgCBwIIUyo/Ui+78zx/YdOmtwKaWFGDqW0s4kgwTvqeEKHNw1CT24h7gC7
	 8fCwGtY1Cj54D0e0Ahq0IX29Mqp2qXyUOX+aKEZ3hRPkxGCQVPvj8AjFPkUc6g5+ZPruO
	 2IsN6JrB6jj9OlNbKeQdm+wUNLAQ2jxBrO5ArpgOyVwOQHV8gsLts98H+XKq2KOWNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e57X2My2;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5895606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 03:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5895606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e57X2My2
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso263622a12.1
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 19:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600788; x=1799205588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RiLZK1qrun27m4KPYDbMkyMzvq88FlWwxTbjU50RhCc=;
        b=e57X2My2c6nRgKXBK4QlhHJpedpv/CPnjqjjW/fGHGlcVl7rwd5pOuUNORC1A+9grX
         jrrJeMkgBnnQYgsM57h/VWAqpyRDrZDTvcOucd6Qs5ZBzCYw0kFCd90bCAJNLE+RFP6C
         B0oHC6C3MW2/qRG7SKLaY/W4VSGBPcrUJeXlJDrb4GKye9R+qXVe93fF4x8n1q5ns48t
         ELF4+oo61llf4K5ykO9GpoBwhd3jzi4/wVArhq1sQHvO0/xZO9u/6hcdL6DS82OZ3uVK
         BLNgIb/m58+MV6B+mY97Fiyf2pq11T/M0VEd/h9WIVpyn8yzVIV6q+WXKFLg+GRnuia9
         My5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600788; x=1799205588;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RiLZK1qrun27m4KPYDbMkyMzvq88FlWwxTbjU50RhCc=;
        b=nT0KjqSb4lf9FTRqkc3XswK7ebuyOVMzkLGm+E9yRhssb0V//c7CllmT/NGCAFBMZ/
         4Ju5fJ2OyN2z8mEnoGNXu/ltax2H3WNkoDDvuRIY1NWW18x5TypW758J20OnT3GBpPqf
         3Eb9wWClAfIrfiATxE3fqTRajsM2q7r4EZfg4hcyR9PxXCH9r/bo10OY2W3kXxJZ8VYj
         gwxQBJlDJbs8ArYgAPQiXGtSFFuHM6B0azVsu4YboEDfcez5tDabxKNU0FukuMxq5nb7
         bV1i5xA9efZeLFcoIlcmjf0zy69P6s1CgduHtE0dxJhJYQzw1x5DvbZxXUIgCkYmLYk6
         bKIQ==
X-Forwarded-Encrypted: i=1; AL+hErEpIIRjFAq54CDvOswgp/wmu5HEPp6Z3QD96CSTXX/tGGOkoT9KIT030qaNXe9Ne0SlWkoYBLBpjCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uELE9K2N4odJ5zKheAiGVvsnaEnfb2p5fY5sA651eaR+bfuYkQF
	n4sKUdWlX9phLj4gMQAYVufg8LchAda7TTwyG9X8C/jRFzhsblgbp4um
X-Gm-Gg: AZFdTZfzHMJ5XQoUv7uaI/uM/Qxqq1084tBTCOAXTnN5tTfyPu+91MBowmERfMJmamK
	TQUWJHoGY6ZfraHmYXT6XvAEiV2w0T29d2ozwshzp4RYyxdLGxNtsYpfap8BM+EdkQPL+cNiEW7
	nDt4MlLCWCGkdJrxNjs4dggIl5s0jIvwYsMNspdkpQjdrQDgV87e7/8urmtIZ5O0nB0xrJ4Bg/C
	am6W+EOHY05RTDqqY+0kohRjVWQY5w2Y0/0rtNpTjhQ5CTvgruz7uBgLWKcSbzBrqt2oFiVUW94
	nogiHw7r5GtgDK67fqtuoYNu7kd0uuoIFydbTVekgmu14S3fbn3utl2CTMZrQyfWcxL+NtVvN0i
	4x60Xja2c2d0YDmnWgrdIQKZegs6ItN6fOeKukgk7SVB0Vx7t0p1tj1DpRUaUxgJn/r6D/8TFiD
	LQj1p9ugO/2NEDLdjqu7bFJmop3mnn3nrwdbX+J4xaoUcvzLA7pIbBszEY8vINZ6gHsrUgJwX99
	fyxzTDfGLkbJU6Boywbs869g4d41D0210nJ4Ob/KiE9w/PBprR8Ygm+VhAyFOze9+j/NdjkEbwD
	fC/yW/YYinA8rp6/eZspCkY4OXZcJVBynPprB0Fw7RM8TX4zSFemS9VvL3tjXjhfQNVwIUh5ubt
	XJLc3ljCClO0sHlTKJ+mAHg9PqOGYiCWC9lZpLF4sl95FSyO3zgBbRwGvDcvv5RKdjDv3wE9cyj
	I=
X-Received: by 2002:a05:6a20:32a5:b0:414:2f28:b3ad with SMTP id adf61e73a8af0-430df6cf6ecmr12693921637.55.1798600788068;
        Tue, 29 Dec 2026 19:19:48 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4633e8666sm9857200a12.10.2026.12.29.19.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:19:47 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: steved@redhat.com
Cc: libtirpc-devel@lists.sourceforge.net,
	linux-nfs@vger.kernel.org
Subject: [PATCH libtirpc 0/1] RPCSEC_GSS version 3 contexts
Date: Wed, 30 Dec 2026 13:19:33 +1000
Message-ID: <20261230031934.3128975-1-ronniesahlberg@gmail.com>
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

This adds a function to libtirpc that sets up an RPCSEC_GSS context with
version 3 (RFC 7861). rpc_gss_seccreate() always uses version 1.

It is needed by the new RPCSEC_GSSv3 support for the Linux NFS client and
server, posted to linux-nfs as:

  [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3

There the kernel asks rpc.gssd for a version 3 context, and rpc.gssd uses
this function to set it up. The rpc.gssd change is for nfs-utils and will
be posted separately.

This patch does not depend on the kernel or nfs-utils changes and can be
merged on its own. Existing callers are not affected:
rpc_gss_seccreate() still sets up version 1 contexts.

The new symbol is in TIRPC_1.3.9, assuming that is the next release.

Tested with the patched rpc.gssd and kernels, mounting with NFSv3 and
NFSv4.2.

AI was used to prepare, test and review this patch. Claude Opus 5.6.

Ronnie Sahlberg (1):
  Add rpc_gss_seccreate_version() for RPCSEC_GSS version 3 contexts

 src/auth_gss.c         | 22 +++++++++++++++++++++-
 src/libtirpc.map       |  4 ++++
 src/libtirpc.map.in    |  4 ++++
 tirpc/rpc/auth_gss.h   |  1 +
 tirpc/rpc/rpcsec_gss.h |  3 +++
 5 files changed, 33 insertions(+), 1 deletion(-)


base-commit: 7f44306728d3e7a81f1f4a1029d2a672df5798ed
-- 
2.56.0

