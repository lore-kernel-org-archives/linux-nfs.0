Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030545;
	b=i/R3gO7hNd2tjmNUe3LGKNeyB3F3iA9aPX+WHVpmUvCpDzh1CoKYbXosKt1Ashf/i0q3
	 ZpJ928HJ9iwRDY2UXyqml+G61eTFrTDowRgvw4BHMECGsTfQLWEczf1iL1c4j4IGk/LWy
	 /DpO/d5IPgZpWyDjTiJd6h2VVI9oEu+GIKAUT1Q8dSy4+VG775jb0ja2lj3OJFBTVwJjv
	 T1xz3A7o6ffIn43DwgB8zU+RKIFd4XXusX4Lz8U6gN15h0VJPOmSHSeMO4lSbIjWpE4rK
	 Q/GtKATG1cMAiUCZbNsToyXJenA3MADbqqoY1OuoxUUzNp73+t6vIETlM0I6+71p7Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
	b=V//II51dGOHUQCbw1UKD8/tu+/D+JtrAcKNqH4FFDYJ1MKy1Yu1fuDTpFWpbKuHkSSXu
	 2DI9A6kmsjb4X1jWF4z8eAkZrJgA0KOSnlGKCSJqIJsX4YMN6qzl82h77FHWUNA1QyZXA
	 RLtAq1stYx6UnMUsun6JMiqMnERsiowZ0Yw88HFOugVtERv29u7DOEqNvXpwO+q8vVCz8
	 pAX6DfHALXW5e99Mo0wwDXigqpvttp/8bFh1+M9+JjnY4IGrWz/bxyf0dP53wmhiTkQQG
	 c+feKkFQHEX0prw1nYj3Zl/ZvFmaJPZjHrAZzlDcVhgtqzeOBVEtLOYDpMHqnvWAzUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=EN+eYjf9;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97448606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 12:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97448606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=EN+eYjf9
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952643d2dffso214861285a.3
        for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1798030543; x=1798635343; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
        b=EN+eYjf9NS1MmsfeMvDvNfNcoI2Q1qaIAIzWx+goazBDfC7oUv/WSOlWKNUSIoBApK
         njg8bYsiFM/Rr0WyHmkVdzDewu52wwicJm34oqsprROZOABTf0JTnxmq0r2uqLC0UbGT
         840EgzhqA0M807K258TnUxG/Y6AGTBl9BGRoebghXDDbRGUUKhnhNzvDpmR9EfuTgeA+
         Sj8z3ezK+kxmniSlVVEYnbyrF4kts3nCregigMkGXsn03tR6AfMN4Ruz6CIjqlP99nXg
         9NIk3DVgDAkUrstArZHDyMkz97e5Az2jt322PPM2gz2FLGnAkm2KzX91B8FrkQmJUCwe
         kW6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030543; x=1798635343;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
        b=ourdBccU1E4z4DnrgD6rx3wgZ0DmrepkcFoTyi8wIp4UUz3V6uit7WgdaS2HeJpQJY
         NFcD5p2WZJN+O3utb5Ppl3t6n7ZMGfUV0UIxq7J1fIeIVA7ypxubyjlEwKsEC0ideoEG
         Rx1GpxOE14av4lwvcwg6z8aslUrcKKqokCjuN+IxKRESuR4mOOs5njHRTsvvh5gkFnfZ
         ieluCyZoIpO6jIiKArqqRJ2A9O+zV2N6jOiNmpd4mC8B6D6F/NohS9iD8kMwpBAtlun6
         Nz0sECW6R5jMeNzEm9QhwSntrBR+aX8fOF73b3Zpo/lS2xr/AjxPkLVMfqb4VuT06TLj
         8PYg==
X-Forwarded-Encrypted: i=1; AL+hErFpebmN3dyEbctNXEtwFpLrjRJK19sgKKJC0QrVrugpfUzNVTQTVo9bA/Wtpogox0S6MbM0ZmJ5pDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsmEXWt6POGCzMV7QpUT/LzSIwbF4fwLlpB95NVdAd3B96OIrh
	WWSLzwM+sqGKTVoaT32FNXJQTiLK/X3tiVwUV6i9WRCl4GqFqzhep7Xi+O5P2eaciMk=
X-Gm-Gg: AZFdTZfIGZ+rjisfSE4mTw2K8miepOimxvJSCNm274PXrZXp0nhdYJgAL2W4HPMfksk
	De+jktQYmAGqP3bvY12CFiDixGFz3g5PJB29zMJcH7SoMJZ6ZiLEBPTd8goh8sNQqgYLGcmPsku
	peX7B+ESwkfa39tKOhxsq9SrLrJD9QU6x88Nn9igcGYe4Dm2v8u46384OK2RrhxAJ9KgqhdZ3Qe
	QtnDSx7n8UzCWTqB9l+qDHGWQCiuVTlehzr2xdG9ofzeUyNDEsh9s8CgB5ol3Davfya+Mu/bgy8
	9JmUBNfhb1A04hSV0Q19iPli4hY9WhQe+Scetcenqynga2i653BBrqrdY01CRL9NX3iW37tLKb2
	peKUlfGn0JWY1jFGiapJr+Rthdg+gbmu8X/J0AWeAbIO6g8Ul47pI+aS7Nf/Ml4mvAVoCm/PKHt
	1943NnFsYaL/7aAZdxk3iRgQ/NARxRmSAOFGuTE8wz4mQvvJPtjJNbyCdQl732QnRlswjTjWb0f
	xNxSnD6qi3oRWEkoeQyGkvjfmf1z6Q6hErYID2F9kKV/WLgcB6UJsf5llCl+pUbHJaVV5/2tbQ/
	oXafBWYNYsOAkWtflV318F2B6p++lzU4X71TrUyLCP7yy0/WD6QLfd5jbEIvelfdwek=
X-Received: by 2002:a05:620a:7301:20b0:94a:57df:83bb with SMTP id af79cd13be357-9562926480amr677095085a.12.1798030543353;
        Wed, 23 Dec 2026 04:55:43 -0800 (PST)
Received: from [192.168.37.1] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95409e1bb06sm728932785a.36.2026.12.23.04.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:55:43 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Mike Snitzer <snitzer@kernel.org>, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, linux-mm@kvack.org,
 Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Date: Wed, 23 Dec 2026 07:55:41 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
In-Reply-To: <20261222070233.GA7845@lst.de>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org> <20261222070233.GA7845@lst.de>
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

On 22 Dec 2026, at 2:02, Christoph Hellwig wrote:

> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
>> Can a maintainer please pick these fixes up for the 7.5 merge?
>
> Only 1 and 2 qualify as fixes, the rest is still as controversial
> as ever.

1 and 2 are fixes for released kernels. 88d6f128d06d went into v7.2, so
2/5 could use a Cc: stable # 7.2+. I've read through 2/5 and the locking
looks right to me.

3/5 reports the counter that 2/5 repairs, in debugfs. Jan and Jeff have
reviewed it. What is the objection to that one?

4/5 and 5/5 clean up after a commit in nfsd-next. 3f35598ccbe1 makes
NFSD sync a split stable WRITE once at the end, where v7.4 syncs after
every segment. The buffered segments lose IOCB_DSYNC, so
generic_write_sync() now wakes the flusher for each one, right before
NFSD syncs the same range. The shared page handling from v13 isn't
needed to hit this, and it isn't in this posting. You thought setting
dropbehind without starting writeback could be interesting last year:

https://lore.kernel.org/r/aG9zIQTuMqmfauVE@infradead.org

If the concern is a core flag with one user, is there another way you'd
like NFSD to do this?

Mike, you might add that to the 5/5 changelog, with the kick counts and
throughput on nfsd-next.. I think 4 and 5 should probably go through Chuck
with an ack from Christian on 4/5.

Ben
