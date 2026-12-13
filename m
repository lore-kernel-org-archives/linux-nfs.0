Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=fXG3YnFDijui65EFliF34i7Mt4OSjDL/OgAz9xhMA+iFj8oP7/hXt4xKghCBA1oi5J7/
	 KvXS1obWvehmofasNrM0jfT6/2JhD1OOLX8djbGYRO/SaX1ahNp+F2pnQ2ixpA+1PThwV
	 wCj2/uucJ9xZGSC+rOvv5h6ohtaDbtf4LjVoIjRmdRebawo5VJWjQOpjku11BRler4Unl
	 oY1NCI8n/dLip4C2I9htDr+6oFlayGosiPOxwqQ5/50mNpIISZ8UuvEUvgXlo1c0ONJN0
	 B7sRvrgTBn72DqNo4Q0P/b1ZQa7vj97hO/2sP0LndT4oSAvmpLccInYLf0HL6cgH7BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=rbm4TPW0mCMbE+NZz2+H2vemEDiLuinuDW7wqp0LR2ipLljT3Lt7zHhpWstHdqj2FMsH
	 pk7Pe5ZyDm4kV1QxeGIAzGPSwTdVVl8FJiq0ntz0AViRiiJ07jEEZFJqy4/+s46h2BWVr
	 WzRdPDJ3k7v9uUxPZ/YlSSZ4R7CegqLbt69AYZ6J4InufQqf9G1ye0R/5ToXtXtmq2kTM
	 Vmzy4S3hyglG5Ua9atUxxOfQYlvRLiNqDMWGkTEaU8y4JlMLp4kOpDv6Y3xQrC/PAvJ91
	 xZ5rbrJVdXkXUY372PP19Lhiy9rdncBTWpAiEBgVxuhzkHrzVU7TFgweeK7fj0Rw5/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C90606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f47b6d9f93so15409865ad.1
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LomtB2AKmNQJfqdKuXF+dxmMrjw5QlzA06D3tzQaOPawNCQrgitR2nn9xst/VoEaBr
         hG6kYOxLSTQaGoe2dj90L3gE3UxJWUQ2qNWCjEP0/sRVCadUoV+GUu4f9fmk1MqtsBGH
         J79QcA9OAOA7Uuqj4ohboKXLPwIcNu+NtZY64VPsi8lQHpbGsEm9JdkJSQK/ogo6Lk3H
         bkTW4j0ky/8GBENRrIloDkmnQkiAjcwzyoYzt8j7oAGKgCuNtWWk5kKl5MEHeMO6BOI2
         FjHQ6X2O2UwITJ+bo2NchzEXZhAYbOuzy0IHwe2aznL8OYtl6WBB9dy/LoSgZwIx8K64
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=pp/xWwozvrLXfeecwo6i3KOGaChpbWti4oeA3gMmTZf7tnGCritUvwRX0TD+nWTxmP
         WIj4SKCRKC4drEq1lE4Iy++WMIx1paUsCt2ZvG3/GCy6GBMQZCLv14TpBQNddsn0YKDu
         lUqFovuPX7EYnKU8IGctubrBzNDqf6z74+quFSyQmz6V1qbZUbtidMNt5KKoOBTPr99y
         WeHSMyhneHOqhRlFaPd+6nMHPEJCCuRsNpKISwCXPd7JQebm9uBq/ddEuIqNd8wuWMAJ
         hQx4IWaQPAgsZGbPEQMaZnt5Eslrs5uflPuJtv8C/wfv7m1PjX8utUQF1sDBqoKLuJcF
         cBvQ==
X-Forwarded-Encrypted: i=1; AL+hErE3RzeVCxuNYheuxVZL3Pkl+B/ZB8bO76VHPXTdEMmyipqQUJaXEtY1BUVTXTbCoSvmhrN60pkyxPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAq2hldbY3T0OnVHuOIKkCUFv04G6+Q9GDrhKw/MaPyGsmKl5i
	RblGu0ZNyA1laUrL4E/SIOxi7wp80DEho8yi+9T/bdvtNDHLXxHaljT9
X-Gm-Gg: AZFdTZctlDz8RTokMhBw1XXREWihTqTP1p9cZquf0Pk04ljpG3VNcfQ0KgZOpjV3sqB
	2lQ3NTrkeYw9aFcBIUfQErycceA9LXYpMWWnHuEKrqrgdp9lR0Uh6K7XVA8/B5N8OHU+fw4Kby3
	XB/jf4/ocoXV/YNcbsRBdjZ7Qg79ZJEdZmNCVrz1xQRS7v/ss3FOGutzRMEMb4Jgl10i667fW5B
	oMvyy0FMVotGG4qoAxhmwLKWOq1dOxF2tAb6ZhFOE5qgTmAZX40f2u3iI2u9dHQmBROSGF3IstQ
	Gf+qVLXsf5weE1C7E3x01mrPDMiDLfHyDYROK746pQyQ6StA44siB1LVMssN90QFOl01jaDj9PI
	96SmK2C6E1P/Va6FsECIIuKGz5lb0VcvSjgbzKy3BnMci+0YvTlqDwxP8uTtd4ZNFjjUpBsFm6f
	gNSuXptnjLvcIhQDYshJGkww4h7vuc++onGnITFbJHzjUbJ8wys7MRPSEkhOPMHdeRD57KAG0lz
	dt2wy5ECEw7cRHzGAXGouFRbD5vW4pfDeZS/e3NTGW/lEqyYiK+vY3uqQ7VMx+6QywKWs0LycyC
	6ObVSUn5cJ0qrVhFT3j3shy8AWA7h3wkVYpzy6hV/aOcjHXQ0wc=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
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

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng
