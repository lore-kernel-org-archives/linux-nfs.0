Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282132;
	b=CdF7AERA8M5SWYWWl+aTdZ3nwMkOSK6t1pPMsH5tilOFk/XzDo1cn0WlzlTB0/jK4B8e
	 CpQcBdG5tMPh4tQ2uQ0ZdEagMFP8lJ1LmfccWxV9yI8EWCHOZt6/RgkpcXMlJSQOxvnvZ
	 1xjHHStKVZZ23utlO/ctixZIrqKDR+1hNFUCYUX3EwzGK/7SpP04WgWC3GL7iLILxi345
	 3hCdWtoFIAhEnizoKJ7Lb6Gq/gvWVmwEObJpxAhQ868AYCXHTlbhHOw8cPgqv+YSxphSD
	 2uqILPmmZ0dVzjiZBQlYpqcJIRuX7FPlGaw/P1WdiorafOISMaMR2oaw22XptOMaQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8r5vWrjvwIy677TeZswnv1N/4k9M6NXJTjVcvRqHYso=;
	b=oHa+EwM3hTJaukYiod0AGybLtVKfkXs3Oho5469uCAtkb/colOjLY8LKXE1DeMNWBqT6
	 uKCw8iHwjAaA6WUMA5Dz/iX75KJavFdfE2LD4bypzW/5z8iMcqG+vRHwn/G+xcCBgXY7r
	 OjZ2Ex+s0aC2gghQprK/tYHE7a8j2AAh86WknXC7PNBnolO+W2a7gY+Et5L8tQV21viKP
	 mcS3AJTXWudXr8m1EWJ8x0Sj10RjsnrAjo5PbMX7f+NtIbFQF4iU2bCPz8rPojDgQvCsh
	 /vZLM1ACqHqZkdI9lbAeCS1d55wmrMWZA+4G5h11xcURlzIc9UMdY2ICFBLZ+uqKTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=dp1Kof2Z;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EE9606A32D
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4EE9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=dp1Kof2Z
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f03eeda984so571355ad.2
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282131; x=1797886931; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8r5vWrjvwIy677TeZswnv1N/4k9M6NXJTjVcvRqHYso=;
        b=dp1Kof2ZqmVRdZJ8wHXzrUbtEyhOLgP6f0RLjzegcFlcvPBvW5+cziC6fTXdLebxv0
         KAId0T2OzycwcIU8s/ykFvT1UkODjHrdgsaUkqzYrFEVGqAmiHhFs6UxwNlDqGtY+vrW
         +sKYC7W9XA9syf+fVYelg7waYHzXa8GID7YfsJd0AfZc0G8vZaGzNhsn18O/GPJG6zY1
         haEmyOMXbsq62nQ+M5WgeoepNS923UsTKfITo+v5IXqfOXMJuLXlWGIIZ8bDxBwex35M
         ZrNA9rLXzUQpmfWW4JUsggrKcyU/GD6tzLt+08xECrNKOxBL7Wlw8cmTU4iigpsGDjs+
         n73A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282131; x=1797886931;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8r5vWrjvwIy677TeZswnv1N/4k9M6NXJTjVcvRqHYso=;
        b=x5lQPbD1vO+5JROCX7iaKcuOVjI/grLJtsfk45Ac4XG4ZIcuS409wpHx03rfDI0bdw
         2LqZ4Hr/AVz4yfTXg1GQmJDUvgVZ70LAHkxK5vHM9Ecgxigj5NxNLKQyxzwJUaymEPw2
         MrMTQle7tNDmHncROybkYqnfp4eTfhuIlpB8CKLXb9IWaDag7213D7ZBA3w0AzwrNEdl
         CKCSu+rtiMp/KqCV1Mrq4/YoUq5jZqqFGUKj9SD2nL0uL8yktJQx5xxd/mJZkw7h6INi
         3q4Vy88ph4G61EWMvxKFwenjRjeRigE956Wi5xO932+aCZOIcTSKEwK3/q8MIHOnkGOL
         HIOA==
X-Forwarded-Encrypted: i=1; AL+hErF8lJme0dg/6uPuqd0BWZW86CIsqt1gLpOJ8P69sWwSXN/T1DhM2HYUyhHrq2i5HBgNHC+HByB/g40=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8sV9w5fhNgXUfneuNWYC5ao8QmECk5pJIvukOB2B7zkwk8WuG
	BXOzGmEwHoGK56bDvtzIKvoUmKylaF5rw9XMfgX+GURvVHNtDCqlZSjl/A/dGnlYnYws+LJS+tL
	+noN/2y5U7QHH9RlZl8CCP3W1DNSFXZ9Xru1G
X-Gm-Gg: AZFdTZd15hFExyWSB/hqa0pKp4zSPTPo+25dEy1sPdLR9VA7JdBYrn6ViT4cblAKKQa
	aERpipvLR9SUBKwLpyKX7j7v8Y2qOmj6yDuk7nH9dfuWG+ucPnLq+CTkCIx75Uh7DItp37tmrFu
	Un1VdsdNrZyeOIKHCaEadY0VlVtaP7iQzyJfCiJJGhiJTeD3Pvf0XvxQMwwYIBs3hTdfWFGIXFg
	vLqDprBpsFsto2A/ueH6fEvhsq5vLoa6N+/brKYozIgsizYxkz5kH6zdkJs66RgvoUqszvpYPDL
	e3jxxSTAUoPXHQsjIb1F5af8x86Bq0qg6jEzfnpc8u5HRUlUEqoRa8StRofprkkrH6R4AY3y9xa
	8QXmFdWO5QVQk48gZ0n8UGAuLHQBjikT1LTJ7jRs=
X-Received: by 2002:a17:902:fd8f:b0:2e2:dfe4:adab with SMTP id d9443c01a7336-2f4a929a35bmr60300965ad.10.1797282131082;
        Mon, 14 Dec 2026 13:02:11 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3cb0336sm3185905ad.54.2026.12.14.13.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:11 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 10CAC340ACC;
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
Subject: Re: [PATCH v2 04/23] NFS: fall back to RPC when LOCALIO can't
 start an I/O
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-4-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-4-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209129.3021263.4195359232601788042.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=452;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=JTdMVLN7Z60cBqlieRvBSO27uE/RsyO7rLs9SGLQTuU=;
 b=GTlxQzQHM/i6gfg9N3rfyLIwIxDDWTT980qKLe4zrG1J4w7aqb6h/w2N/YhAx7FGclEOtyZr4
 hobqUWyYSPSA5hvpJqjvGvN+rt2iyJk7xPuNv4oEB8bypEHIum+El2Y
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> When nfs_local_iocb_init() fails, nfs_local_doio() returns the error
> without completing the header or putting the nfsd_file. Since commit
> e43e9a3a3d66 ("nfs/localio: refactor iocb initialization"), that
> happens on a GFP_NOIO allocation failure for a WRITE, or when the local
> file has no read_iter or write_iter.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
