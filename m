Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282104;
	b=AMBRtjakSFfqcgOqadF2VwqLdg8rdCnZivABdepp2g+cEO1gDDW7TG2osc2CWlieTS8N
	 z0h9ILvbIyvoePmbVkjL3jkAjRz88evTrUlH+HVWjKgV0qPMdIeWMYZAnRSP5ZtrGf/Tx
	 0R9kF/8McVHqBQTizx7qMFcqDFoVkd+c4kz9w6NCJow1QiasYLbwhytM+iMJ9SZ82iaCb
	 36aH5dSwwiDYbwdJJW5YLfg243rHeCfMXWWNFk/BECOkz6imrsaQvtyjiM9dclLi2p8aN
	 M94FkjAKtpC5sQL6/lRHg51nWqb1DT9unatPCu727LUVDBaopgHUA6BuNR//HdLplGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O1byu9qOvQKrch6mpfeU+FE0TJsSYnb3xnNrwjlB5fk=;
	b=hkV61x9chhzmmJYyyNjsbqkRyl4I7ZPLAAHlm06nzi6wsHv7RuVaSb/gbljADL82yYVc
	 nxO7hAfn42whSHljI6doqyfQ2GpGwv5N+4cCF2WDbN++fk6qYVMAklLY8gPIyGb+GV3nY
	 HkrV8eUkZ7v8wsCHBH0TxgizWrNqpxBKQTfpg2WOIYfhBb/HtMiyf+B+OIBgGo8nbr2+N
	 5amhyB6GunGV0LXkl/NVITd8gCnVeyLBG4ISXXhAIRFgJlNio1Qb0x2xo3y1nu0y+i4y9
	 0KTN0sNZsUZpTafiNw6w22q1tk0GUtpXofsPpWZfHY9Qk+F8ZWQ3gIFD773+AA8Y3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="fx/7MKkn";
	arc=none smtp.remote-ip=74.125.82.100
Received: from mail-dl1-f100.google.com (mail-dl1-f100.google.com [74.125.82.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DD3606A327
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DD3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=fx/7MKkn
Received: by mail-dl1-f100.google.com with SMTP id a92af1059eb24-1a3c08d6928so91466c88.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282103; x=1797886903; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O1byu9qOvQKrch6mpfeU+FE0TJsSYnb3xnNrwjlB5fk=;
        b=fx/7MKknIyAIaSof1Gnhb2dfvLPuc7OXgDou9EtXzrHUzP9Uyvw3Nh7AdyNKgaCq8k
         mFKEIPC+qyYD5+IKOr8+ZuRKaOwpWECZojQpJUH8kTmrGghGC0otL96qyO/6G+VTTDjV
         jcvvsCyEopE3wnLF7SPeDQ96oMm1vmX1ozhfFoTqmUIm9TqGdPNcpVNhLqHXu1+PAtdx
         W/r+Q7oofUQAbDJ/aOGmE+n/m1B0gAnfLWqaCF7SMSxRKDCEeu+h+FgHrk95pvPbOk8p
         9R8CTSlSQKP/3EWuZ0zv9i4IRbWmVaZn7z+FqjqOmX3YOqFdymnHxi6yN1rwSfGboC4r
         iSBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282103; x=1797886903;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1byu9qOvQKrch6mpfeU+FE0TJsSYnb3xnNrwjlB5fk=;
        b=sAnUPJI1Y8/DZc99IiuEDcAmYzSowkXeB9y2PaYFZ2JdBvGhnB1iJeeaLIGFY8gSzK
         +Jn/XuvUU7ab1LvHOr0w72KirgaEOVkteYfJviASiDewg1bUIv258GYl+Xh+iXI26VOr
         5WDMIYzvacBOTULEZI2BxHG7Lssoe3tTsHXxkrjORyOZh4PK7zt7RtJknPr/IbKlXUnL
         qH3yldcElzV/4/yTynLDrY6n2QnJOGsJqeDId1PP7AOleB+kbYSdel6j7UdqLYZEbS5h
         Mr/dfZe3xQFlcO2zCRKVbbioy9V2Oct7i8VARcFdwTAF7j/5zidGozkKsTH62kzN0BqI
         pJGA==
X-Forwarded-Encrypted: i=1; AL+hErGFlLsz3bT1SoKqgF4uNNzi8x+yO+8hodTkXro/TcFve/2dJkfsma/1hFVZhqJUMw7UF972CfqsphM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEq+/RqMKizuVkYV4LLCIlabLy1pcPI1kWKUxIJ9D1XmGfIKE1
	ADcz21d5EkfAhfSe88O3NWNE4aFLd4YCgByqLVC3ISgHqEEpQO/lgbq3n5X9IQ6M2sRf/prs1EX
	U4X79EfEIlPT/kKoOWaXLe2qprXXVjFwleewo
X-Gm-Gg: AZFdTZesMS3mKqZkGYlDASDDM1a1mi1TH7q7mZNn4KKZafxN7ccMC1/95PkFB/XfDn5
	2mLK3yjOMabAw32uqTQrhYIHw2dM1aUqTpA1EyvRhY3G92ARpu8BIh1PRmBuahVB3BkT1XGD/WS
	DcPJIe71zRAb0ihdqncxshrVoQ1ktjvKEoB8jVj37tUrae6gQreSUP6HLH5qQWiJ5wlkf1fqZ8X
	eYzYEcIXgy7u104lErvrX3QSx20KGIqPOwTQP8u2IKb0/NBAB0w3QECvDbDHObFge2chmwjYK5O
	JvNtsariadunoqWFwnl64+aLM7M7kapHqmQKT2KyAD4CO4a29PkW5+qW/NaF7m9kAlM8V6sbYEf
	FswASMO+6Z2htbfnhjs9LJtg3qoFe7H7vxBem9rE=
X-Received: by 2002:a05:7300:7f9f:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-389f643ff62mr9379087eec.37.1797282102989;
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f76ae556sm1038756eec.13.2026.12.14.13.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 3AC923417DC;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 18/23] NFS: start writeback when a write delegation
 is returned
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-18-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-18-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209143.3021263.14807579057421281637.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=597;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=ePVJ6A31aJaygDC7YRU0p70p5hryDuIOLflQS9BDubs=;
 b=dM+j3X3Br9M993P4siKGUkBT8HPnCbNyH82kkhJY/ozwpP2s0N6yOisq63TeY80O9xuNp+ni3
 ztT9ScO8bNLBRRQdc8uxI/pHS9+NbBJ1/5VSQXkc4RHI6I963SB2kit
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:24 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> CB_RECALL only kicks the state manager, which sends DELEGRETURN without
> touching the page cache, and since commit 4816fdadab9f ("NFSv4: Don't
> use synchronous delegation recall in exception handling") no
> asynchronous return waits for writeback. Data left dirty under the
> delegation then waits for the flusher, while another client can
> already open the file and read stale data.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
