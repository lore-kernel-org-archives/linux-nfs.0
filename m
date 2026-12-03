Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306606;
	b=dGu9yvPzwZevr3ZAhs55aZTJgfbUE8mbaOwawPTFQUXvDSpZcPELJ80cyQCLTN3DCdxX
	 Wqee1ytWkUsFPytN7pslo0oQadLHpgzYt/PMCNp5jIaOq8PcUP3cPYsElBYcBvUZdC2b6
	 b4YkPjoQOpKNVv0O/ljAk1JMLuXmidt06F8IKc1+bs6/tC52WiuusdTSnHQ2TO4oRYU8z
	 Er8Uo4hGBZbMw6xDJPsMtvggwNgvuamsLsNZx8R4lWuSqYxONf6Ei2mOyOLT72OYYOYp3
	 HS1+F3vuM0jna6RFbs7DelRTfinXC1PZDuKgwjr+ZG/vvRDVvZ/fPtzfN2Wu0sSkn4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
	b=kmHU8lGEqSTi+Bm1QgsnooWCF/LBcQPhpXYMDHvkMn5QUH0oZEbVRmE1cI9X7e3lPEej
	 jcW8CuCLcFZ+ueA39qi2xHtLZt4cs8eSJ8Lw+0cYbRt1Ei/r/8WYO/dHeK0n4EkN/YnQY
	 dUp4WFyq2CPVQSFXQF16gDCR8QyePDfCum8CiO3jgToeJYj9O+b5pcQl8rkGDAPJDil2V
	 sfnF0y8wP2bl+ZFq2ilrgd7zVqlY6fKLDMxUMCpCVvPKWXoZ2mSbbasvKioeCCYCZDUfN
	 IjfnRhKNUzqagE0gV+PbgXHXGRNy0iAXSXjBAEjxHf0O7vXG5FMGFKWRnwNRzzBzlFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=lcVujYTC;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7EE606A334
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 14:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7EE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=lcVujYTC
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5430f70c827so165332951cf.2
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 06:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306605; x=1796911405; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
        b=lcVujYTCch4BCn/dT2j51Ja+B22Ot1MtExbqnw1gIx6AIYV473ZFs2wmMxVFEAxipV
         3f5slFBCRz9glnM8yMtDU6mOvL/tDTKVVLhVBuljKBln0iBgMyqW2XJcjbqlFOy0ETFh
         DZUYM50v0lfLvVt56wCqHASse4CifZE9MCEeNKq5Ijvk8jhlR1/edjNchTG+3+L6zJh3
         jKznLLoCvGmBZweGJu1CCImZ7ZzjQ6tLmqLfQTYB8qsDcVSAzZpXufnoMmOn9agp5mrA
         9Zn5RYYDlxSUy4SqHrvxM1iEicrJHYa7/XgC3TIFFLVMKEXt2T39DNpx9mtXMRJJDVO/
         t4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306605; x=1796911405;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WpwuxYm9sfLTuKfDOjDJA04M0fMlLrtg05FIONYQMAs=;
        b=lJqiStMqcoYASHGCw1cZWzFx+Satt1nZXLzGdcnMrsHUZroDRT7HHEWq9YiFBCld7b
         eUSvCM48xNyrCma8QcVbiJE/qQdIL3UOiO8TEvDFVxPw3xFmw4W3Efdq8t7NNLLXFZ9y
         R1aUZXTZgKK9U0oKlA+rRf4kgzYZrkl0OwX8QhwzIkwHfCnsUIwAkczFBqSWNFAOsTRa
         U+W9VK4vsfOPYyABCEdA2g51bh368kUc3RU/pClsIrdlsKw1hSxGkzZW3uJ6oZsO2ZEp
         oaQMdMk5Lz2tNoZbWwnwStTSfRnCN0TlSniE5yxTkesuGVlYlIuPrNlNwRk3VeTBiHnX
         Fw8w==
X-Forwarded-Encrypted: i=1; AL+hErHuqnRql6xO++unnj9Gwdv/kxBAEVKXegezAgRrUayM9NT68ci9JvFMyQZISOyFpDoMHRCXjN2uzmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AYWjJJ/ZYq1WebQq/QgCb3kVrRoQ3BAV8BJawKNi6MR/kLR6B
	CBDfQ/h2d7enIQNvCX7nC6k4q9soFw/x7tqlQuvSXpMGpKglxi/3M3EOXVeL2q4bMeo=
X-Gm-Gg: AZFdTZeV0Qj5fBkdA+qUo+V75NSuaPGKNPLRxbi5jaPGW57yGTZ+5djdP0L+Z5Yo2EQ
	3LnyqoxhTl7Bw7Z2F9aIdmgwAHUL5SlA6WYWnQ4OaJOLjv0mbqJ232hC4CbokFF01QpoVGXR9CC
	D/erU4xwXP+XlC/rYlpmNq+jXQAoW9A8qKIehI5nBUvys8TlFNhyF87HRFzdTfFc58eiOQvxhLj
	R/JjCfSEJ0EfCuB5+j1uOeihwZB2+yBqGB4sHFna+8EwE3NsuZDcPsWRrnXK5wnZBo0EnEbo8BO
	Iws3R/ZxLxHu0Sjmg8kFKWjfObOmoHZyeYvY2tPMzjTBYiNuSVJ/mLFmMYdIEp3oqWJhBNi9G4S
	P/w1/Je2U5rlbsDYb1J/+xnJFZCxNPgQTSwoucCcb35rY7Oheugju/ChIldMRY/2qALqAMYyqB6
	6+4bgHlX2wF8LkxZSTJ3EAggOsmndoI44grTzHzmh96r9/U//PVtkKjnGZEdd5U7K+c+2d24Sxb
	WK/mkiDS6U1DGb3URg228kugzHo6frAdRjOk9X7VbHk9H0XD8X2cuT8d3kuutqQER62HKqfe+lK
	dsVdDlbuIGcZ8c6Dy9PDvx9ZhrXoQVG8gOmgzdyycVusovKf4iJK8GK6ulOSPM7XltHeYpXGY9w
	0Mszw/mAYpHyGA4mrjbODJIRnPrlYGCIlw+o1cSk=
X-Received: by 2002:a05:622a:2507:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55d76a2070fmr824067431cf.40.1796306604770;
        Thu, 03 Dec 2026 06:03:24 -0800 (PST)
Received: from localhost (pool-68-160-167-46.bstnma.fios.verizon.net. [68.160.167.46])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2c6sm365503251cf.12.2026.12.03.06.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:03:24 -0800 (PST)
Sender: Mike Snitzer <mike.snitzer@hammerspace.com>
From: Mike Snitzer <snitzer@hammerspace.com>
X-Google-Original-From: Mike Snitzer <snitzer@kernel.org>
Date: Thu, 3 Dec 2026 09:03:23 -0500
To: Christoph Hellwig <hch@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH v12 0/7] mm, iomap, NFSD: stop DONTCACHE writes reading
 back shared pages
Message-ID: <axF2q7AuLuSzQ75M@hammerspace.com>
References: <20261112190911.84702-1-snitzer@kernel.org>
 <iushs6l3mjqkq65srej4gevaf2oeazy5j5miaipy6yxscetzjd@d4ti4qgbhman>
 <avtr9YaUNyjGHk4h@kernel.org>
 <axCkYqYo0E4DzscV@hammerspace.com>
 <axE0vh_NJDG_pSM_@infradead.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axE0vh_NJDG_pSM_@infradead.org>

On Thu, Dec 03, 2026 at 01:22:06AM -0800, Christoph Hellwig wrote:
> Hi Mike,
> 
> even when you drop me from the recipients list,

Yet somehow you managed to slither out of the depths of your ego to
continue your simplistic effort to taint work that you didn't even
properly understand when you were given the respect and opportunity to
contribute in a meaningful way 11 revisions ago.

> all my points about forcing this benchmarketing code onto the kernel
> still stand.

Handling misaligned IO isn't some conspiracy. Please stop your bullshit.

Hopefully Jan, Matthew and/or Christian can see through you being your
worst and realize my changes to DONTCACHE aren't the big bad you'd like
them to think they are.

If not, fuck it.. I tried.  But do try to suck less Christoph.
