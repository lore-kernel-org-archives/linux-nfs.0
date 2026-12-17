Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530530;
	b=eI7an02/F2gmcAbqxcpkTdQdpfkZAW6judo24Fedtu6UGp6U98ulemU8KKCrHvZ3shZ3
	 k0+BzrcaqWW1QssgdyjhEi8+jmSgoVOL7BEqdt98t6/SsoqNGaVIj4QvAfPRmMLf0zm97
	 5MzZbbN+4J/VT1pIgFlG5FavS49h5DjF+qE/agug1oJDbCqq/7OwzJeHjI9rQdDysbuWZ
	 ab3zottvAJMBwkx6m8lCale8Mp440ESzlfgZ5iSqy3a9Y/VCZb8AvCkdrVYUBr1QtGx0Q
	 eFXJTnIMqcRkqwBAfP/QIB/czoyfmRTgLVZXQs/kowzBAoeXbnffsibGNr3QkoMdm4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6SGnuRo/eN5uzZkD7KcJUGSYUPCZkywMzhXVm6LGlz8=;
	b=074pOu07c+SfSU+oFuD2cDtyoTQPz6QCvgxVE65GGc539rVY2JQumZjZgtFKLP5zCpTh
	 S8i1HmwnT2toQg4//+qoeoUQM7MBhVmCmO7qJL6T+4ltxlMVERvfJ68TUzMzS0bELP/sD
	 KIRQzjKTPc9DY1yXlxFhs2OMoJ3kSP6hqQ4JKdjYnXm+TEnEKKd6Y4+Pxy0LlQRPz2WcU
	 YNxpYpo3C60+hSUsnOsTZ83k/peCNC44pdDmBWTknA27RD2f+ZhWkd/T+DyjozxWCbkuB
	 DLbsCV5F3Vzhocv81TYO9D1xahNscsdzqfNrUUt84uxLDAfDVS3e0YOG8LjcvlKgLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=woguHJyW;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D41A606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 18:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D41A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=woguHJyW
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso574194a91.3
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 10:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797530529; x=1798135329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6SGnuRo/eN5uzZkD7KcJUGSYUPCZkywMzhXVm6LGlz8=;
        b=woguHJyWLFOoDNdJmadiCDOSvj54Um0KXZvqjiAPaarFSerKPKt4GS+H4ZgG1gHQeK
         vRGQpS4XU2lk2/gBEsKEr+SoxHKpf38v3tL+KURhNT+Rpf7tFSC+Vjkg9WcyL20afeQ0
         ziEJyJtuxxdCFjDWYD3T907w043Zl2JnY5jWNr9piMIwvQbmFo7YtsTN19UnfHoBP4u8
         3CgJOJQfNr6RTsg2380nou9XZMu8tEB158iB7NgiTnCeEsz3HaISPqhWeIowhAz6uvK4
         udhojfTnEq8UheyWgcWr0MOMT74mqXcnvBLjyJy1LKp2LT5yg5MlMa9bnesm8XbcA2PT
         dgXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530529; x=1798135329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6SGnuRo/eN5uzZkD7KcJUGSYUPCZkywMzhXVm6LGlz8=;
        b=FApVPsizXPTaM00N0V52Lv4nnoGvBR0fphDqkywh/nAHy0N6ZdH9kdvxrA0X7DW7oF
         1qK8rVFTTEddxRGqfNZ1ycUN9fsW7aXhF0zXtqQdGsO5qo5glFFa2jAyA6AxSwjQXxmz
         mt1UY5geedbjjC3e1VCVrAif1wz0ODPDtvCf0K/gPtziXiF3njMaeKBB4JevLKWOAxQR
         d4hjRnvpO5LbVsnFHS3irWLK+TQsKzD2udGegg37CgP0vBJVwP70NVybZByxbRMHQRQ/
         PnpWXob9vCcthC81xNfvx1WKQ+ViwW07qfn+YcwRYlogzE4FKMWBpFY8wc+JQEVMFaYG
         KAug==
X-Forwarded-Encrypted: i=1; AL+hErFkdYa9M5+B4vEutPtXa7pJ8uFo63b6B2/+mb0JACryI9SPwqA9sCyjM+Ldnw3x1qg+uF2AcCdRrUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYlF4hTIoaQRD1GefHd50BM51V12zPxNeBRfi/HxozAaYuEJKu
	+bRiE3dU4oQDH4KslvsOOwz/22btvHddPFGruGQT9jQ2+TgmST2EQIbakqW1GqvkMB1y3wtYRuu
	cX0FjhbXuN4ghMii/YNmn/FimVTrDq0EdEsce
X-Gm-Gg: AZFdTZemVeR0b7fXghUQcHPC4/nwRhS9cARVO8b+Z/cssXfz3gJG92B2jQd7z4/OyhK
	lInjmQpnGZZmwwM7jK708p68uTPv9HvP2CIOfkC0QpsLUXQ5PxGQZ3yDHyAU1bauTCWu/sfEgKz
	oKUpCmQJTrbU4jqrFoqGbLAAljw+ImCgQtk0Q6PUu10ViEy404A8drFM5P7WZ7U5V8ifdVTmc/T
	xSOzmZC5u5gYYNqXgDxjg/N5I41nel83m9VNPjuGmq6Vk5lTeoVb0DfgLNDPkjJ6vLS2eU9dxNM
	frAf7NG6GtM8VoKy8N2SbB3/VLHB9CM9vFLUdSZa6Fik+TYHjyxCmH953sdNl0Fk8AH3UNExMxQ
	GGWk2naNKh+uJnOt2isy7ohy4PUxzrEaNEh4zm1nChhEhCBRAaQ==
X-Received: by 2002:a17:90b:3b48:b0:3b9:59e3:55c4 with SMTP id 98e67ed59e1d1-3b970008834mr1794489a91.54.1797530528795;
        Thu, 17 Dec 2026 10:02:08 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9898faa1asm44770a91.3.2026.12.17.10.02.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:02:08 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 0074F341873;
	Thu, 17 Dec 2026 10:01:38 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: jlayton@kernel.org
Cc: anna@kernel.org,
	ehagberg@janestreet.com,
	gakim@janestreet.com,
	hch@lst.de,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	tmenninger@everpuredata.com,
	trondmy@kernel.org
Subject: Re: [PATCH] nfs: account for folio support in nfs writeback congestion
Date: Thu, 17 Dec 2026 18:01:37 +0000
Message-ID: <20261217180137.857570-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <19443e5bf4b3c9c6d03d75f29ee8a472a03979ca.camel@kernel.org>
References: <19443e5bf4b3c9c6d03d75f29ee8a472a03979ca.camel@kernel.org>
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

> Tim sent basically the same patch Friday last week. My set is taking a
> bit longer than I hoped, but I'm getting there. If it helps you guys we
> could take Tim's patch in first and I can base my series on top.

No strong feelings here. Maybe breaking this out of your 06/23 and
having it stand alone in your submission will address all concerns: easy
to backport, reduces friction merging your series?
