Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921258;
	b=Fa2fo/0UVLaWs+FZgB2oC1mF5FuU2cGIwMXtMYK8XQAH5ywSU+cX82Dnh4PLqkj4oaIS
	 cwQOAHL0vjvn7v5HY9DCQIJZtDyVUEkwUj4xz8a+sF/1oDkJ/HjEjhzUd6hUqdb7kJsvL
	 AoVX+HdCZZswZiS2XPbJQrbPW8JskTphVx2hLUIHF7axyXZunerWyVR4w0ZrdrRzC+KNb
	 +/at+hEm0Sfs/cvFQdAPf94Aow4BRPakDpUfyHjZ97Ean4wlq7xcbo71r6a9Pp1I3aSRy
	 5zFnZSq9WzV9S7vHK0a0PBs0EINRZxJ0980SQE/Y9FvSm9amRDb5duAFYNvosj9X+xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
	b=XrE4hEaAnraF0v8EsIZ7+NCFQk+w/yjFgJiklar/UAuxkr4Z9x8jLIrp/8JlVswgQX2m
	 Mt2u+fZgXargHrsEMjgrNH3SfbSxtsWnHLcN7oPBBefWs6kh5kjiwFabH05eQX1Qb03Dp
	 0BxtNR6KmAIizYJlo8P7GYax4jVQ816kNXRWqEPzuae356E+TBwo7bSvXb8x28UwfL5E8
	 mp6tq8wFNHjn8/9cweYm7K58xSGYqzHDfakWXUzivlYGN+TRCz7pfczMX/AMAI31tcpqr
	 tLcA1FrB6scYW2H/Mb+Qg+9+KutLRHXaTsABOIxR/qJ4bbU6ZyXMMgjLNdmc4TtvFgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=I1GZ3RVJ;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E191E606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 16:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E191E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=I1GZ3RVJ
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-5722bc8ddc5so2005b6e.2
        for <linux-nfs@vger.kernel.org>; Thu, 10 Dec 2026 08:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796921257; x=1797526057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
        b=I1GZ3RVJutRg8CB/A4s/FbUTMYV/8NYriCGhoqJ7+2+98oImgDBCL8dPfmBeg7g9nh
         Bol0nY9BA7jad3c40FW7lZIlQfvR+kQRGb2tpPRFnYSptKBfqLrL88H4aIVlovRCSu03
         Iz1NBaeEiBX2SmO7OJpFPkE/Yq24YvsYahP63QeecP7Gg9pUX9482n7FhP1rFM98v2ai
         38xy2/NSdUfl4woWWqxDQLdamTnqeg3JP1jdkpA0Pqh2d3WeqGzywY4570j2jXUDTPkW
         /h3UI62pzt4zTsJHDVqjPnbzLi31fmMin3cSB4nIdwwEcy94qmgwGQ/nlsIhfVItFI7d
         HnvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921257; x=1797526057;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SW56ayE9oMAX5iMvMC4oBzm/Rup93quoHAONuSTNQQM=;
        b=kbbBtKXrBt+0G7qy0eOhEDEdEPgM0hThCnhBsX9Gk/dPfFCtOPUa/KEx6WQle+0HGi
         ArB8oNIoigNghAo8TYino2GREiRtjidLxGJBozyzWXyHyLKWTThJwU2RBxP2CaXaKoRE
         VbdcIH929Bn1zTN9TkbHe3xAcdSgOMPTmjcAFH64328ZBwTet4QWMRxoUKzs3DQugSO1
         +bE2Cjaw6GiFbRiGcLPZv6wHufg6Y9/XFPjvtVWDDNw5BOJvmcRO3vFT6tR8U9zZIx8t
         BqWjYtRdhKFCrYsp+5BZmiAGOXb/ItYXQrcjfJbOeLsi+J+xP7xguQIQPwqU2rEnCFx/
         wFfQ==
X-Forwarded-Encrypted: i=1; AL+hErF1gcV+V2jJ9qZRQ2Bl6slcJmDyeuF43NbI9S1qonL7K/vsVuRnVRa76jCjQ0Xl1hqBBargZFz4bwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvBdM2squFfv5LqqtIXUaBwv/G9yGLcgmUgUKJDlz/1cteI7fA
	vvTGp9YHTYSiuGvRGaDCgfbZT9nribLsxmGF59EFoIzikTC1gIhC4jxR07nvHEFvQKE=
X-Gm-Gg: AZFdTZdnE0e8G/iTC9zISs+v5KFg5G9sED3Q24hfHtnytoj9t9Tf1zqtYJC6tuE4JRe
	Sff/jEtmKE5/H8r3u8pMUtkH0Z+XfiEI2nz76zXM3wqlNG9RS0IQ8XWHoHC8CKWSjyAR+HFnup8
	JJWu/oyuMhVM/NCkCJK+bBQF3eZjP9A1cr60lmXPqgFxlSEzWcHP4e+1NYgtFR/8QYkMKxychgx
	qhugQfefVpQrsWX1GKJCXMW/KY6pElnHdH79NObePRsBdr8sv7jwE9gg/CzYTFsnmSIHC4R2tjo
	PvGSRSI0U+YDFhOC1Rj1OehmDlICgD6q+rB7wDtk09r4zK+P8eH7dkZCBRD3yadTs9JsATCvTv6
	8doVZSVRQNiYyGb4gXZKlBIVfJwAMPF+s3cRuuIelldFwRC6x9eDqzYvhQGojONcdRQqUYGdlmH
	NX9QpVreEZ+d5dSAQEh0oFBZ2z50NwhxCy1Kd1OA1ITz1xqJvBYcwfS4phWEjlPg3nVR34D17RP
	rjxvviO+vvrgoiYMqnTEnuQeyo5ne0APk642A96aPq1VwoVIkpAwYRg6ezjCQMKV4vQwivcym9j
	L0DqfA/VreA3Nqtofaod4YcDqxXoJvTNHC5nUmnoOAqRwciH
X-Received: by 2002:a05:6808:13c7:b0:4d6:90f3:74a3 with SMTP id 5614622812f47-57f93efe462mr5934201b6e.46.1796921256741;
        Thu, 10 Dec 2026 08:47:36 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f96097180sm4072688b6e.13.2026.12.10.08.47.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:47:36 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Daejun Park <daejun7.park@samsung.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Mark Brown <broonie@kernel.org>, linux-nfs@vger.kernel.org,
 linux-next@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pnfs/blocklayout: include linux/pagemap.h in
 extent_tree.c
Date: Thu, 10 Dec 2026 11:47:33 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <02E747F1-4AA2-4357-B31C-88139068564B@hammerspace.com>
In-Reply-To: <20261208012755.2570332-1-sashal@kernel.org>
References: <20261208012755.2570332-1-sashal@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable

On 7 Dec 2026, at 20:27, Sasha Levin wrote:

> Commit f770d34f7112 ("pnfs/blocklayout: report data lost to a failed
> LAYOUTCOMMIT") made ext_tree_mark_committed() call filemap_set_wb_err()=
,
> which is defined in <linux/pagemap.h>. extent_tree.c does not include
> that header and only gets it through <linux/nfs_fs.h> and
> <linux/nfs_page.h>.
>
> The pagemap-headers tree in linux-next removes the pagemap.h include
> from both of those headers ("nfs: Remove pagemap.h from includes"). Wit=
h
> the two trees merged, the block layout driver fails to build when
> CONFIG_NFS_FSCACHE is disabled:
>
>   fs/nfs/blocklayout/extent_tree.c:756:17: error: implicit declaration =
of function 'filemap_set_wb_err' [-Wimplicit-function-declaration]
>
> With CONFIG_NFS_FSCACHE enabled, <linux/nfs_fs.h> still pulls the heade=
r
> in through <linux/netfs.h>, so allmodconfig builds do not show it.
>
> Include <linux/pagemap.h> directly.
>
> Fixes: f770d34f7112 ("pnfs/blocklayout: report data lost to a failed LA=
YOUTCOMMIT")
> Reported-by: kernelci.org bot <bot@kernelci.org>
> Closes: https://d.kernelci.org/i/maestro:e6c2e817bbb13b4860911e73ce6c66=
ae2729dd90
> Signed-off-by: Sasha Levin <sashal@kernel.org>

An easy one:

Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>

Ben
