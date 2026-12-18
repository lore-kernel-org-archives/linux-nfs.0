Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606779;
	b=zwUklE+rT+HwhxMAzYqYIixDBnviPlt4RlGzbztE1rCJsTC8OWalygknhbjEdwZAgBlQ
	 +Hcvr0O4wUkBPtIwu1bYnsDfYOqFstoDzfWXCZa/n6jWSn7o/1qdhyA4LtTmkgjimZv/t
	 WckKbgtunM5W/geYlT4UnxwDolIMANWhJeLVnS1bFbH2JEZ9Qo1VFKSaevMtg3rL3/MCG
	 1B0jLbkgtXbWMAJhm0enjGi5FRKYQ3W8Zb8CzbVRSTv1yrcbJa4r+dhMAaEDc4fIn8122
	 eaelcMO/NbsEhcjIjkpm57fySG76yfB7wIQ3jEcIGcYuCZ9goG4t+GKXojo35XacZBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606779;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=9MuCBbKZthNw4nQEd5GmVlDCH3H/sgbwxunrC0IKyXU=;
	b=JmzLh6N2fz16q4fbROnk6z3dgysXDiC7NTRAtNfvHOu5z0TLImJC8afApUttSOTajSvp
	 3Uc388muyzxEogTWU0Kk7+j2thoYE4ZdFM+1RyKLA0/EUCzdHR/dORXyWnUWCmXOAE01d
	 07679/QprGCXdUsOrfepCk43ziO1KQiS15V6bFbHFs+3Mfp39UzV+vghIHl6GKdNKkL0L
	 hpLq8ncKjAtQj/05yMEJVoaKRvtAIwMu9CrUs8ClbA24AsJLytLV78z93Q4I59kuvUMon
	 hZuYmAEnZUT831JIbJjWTFnxvmR7IyEgmN5r10UzZdAvYFpENKlMB23O337MdJCQ6VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYn9Rp6Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7C760A2610
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 15:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYn9Rp6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B82F1F000DD;
	Fri, 18 Dec 2026 15:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606779;
	bh=9MuCBbKZthNw4nQEd5GmVlDCH3H/sgbwxunrC0IKyXU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=JYn9Rp6Z8TqeZh6rvG57b5OmcCZ9tF452beqydX58s8+XwKkSDCgLeVCfC2Fbt2+K
	 FrwMhhwWMmh/zEXuL07h3gb2C884PjKo1ejzISVS4DciWe5jzFCE/FPCSie1xi/CTp
	 +xVKREuD5KCBLh1qyMtZ/tdDXfCd6ahooqiQ2FX/HxJY/OWRLj0WFxFDUtfSyjzFn/
	 RQRLwRu17CYYphrg76dahFAL2NLN8QFw5y1YlGMYOPjCDoOA1Thqb+fI7aMAQUTCPi
	 fbwLTjvN6LPQ/8FvMaMdbKDBXil73mAeKCCmbxgNR7eCUm9oTdOg+7Mcee6LHip4cd
	 jnMfJy1Z2ilFg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 68B58F40066;
	Fri, 18 Dec 2026 10:12:58 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 10:12:58 -0500
X-ME-Sender: <xms:ek0layN9JDHHkd9tC2mr3xatGMAuXBmhzHVCldMWqj6fWjGeMdq2xg>
    <xme:ek0la7yNyUZKrIwHJzK0nu7doef2-4I5DSFxljuvlHux_OqWEavU4tZmuABcoVab1
    3fQKM3w3tw1rbQakfqkGNuKB3cOKEncOLQ6CIIaI0k1k9r6onOBRUh7>
X-ME-Proxy-Cause: dmFkZTF0VJQF7mdZtzq9VOsCwr5k1kqDuuWYYJ5r8CwWZBYUSGsD/KfaUsOWqeLsTUTsxw
    MaiqPov+pGBQvU6YL8fmH386FMatAWUoHGgzY4lupZq8G3ios+u6hRw4b44XIEKQuCQRhi
    LIiFuTBZbNa5bUGYEBniOsqIIt33bI7QLQbe/t96SJUm+FQlSO9TIrK8GtlHhrCQZxGgga
    3xCcoKujQDRX3vlVW7o0Nzxh9ySO989R1+Y2DTUraMiAQG84njoAdm1LufN9LpDHxYjgxK
    qjHnTrh2HNtJcOTUB/B5mPb5GEG99BZwk4oUN/qY/NHNlkuLkNbIQK4vAOYvEAaO4UE4U8
    Q/KnmcylFtg9hbWvhv5NI2KGY5hYXUjTMwM/Y+iOUiYhbrwGZAydAAW3k9N9w0HPsvvWsL
    6aMwjOpy3nIjvZDKMUWW97D7vMxNy/c+3Rx8a8FLSW2MP7YmmaS7PSuvVy3rKNL+Xa+eHp
    XTis9/BnMDW9SO1PtbE98ENasKmiEzrzVJqrpnIhjkilsKAIgkZiwvtA+4hOn6DQIBP6Y5
    pOddDDhqYyf2KWuNjt1Kg8OvoYBuG/wvYlurwQq4M9ZVtsUBbWEgX1aHA8zU1b/5AgluJz
    mWJ+AsXi6if0SXSonmZTxgRuLCiYin1din8ymTI1p7YwwhKpkAnqueB9w8XQ
X-ME-Proxy: <xmx:ek0lawdTP_YwXevmWzixNa5fUqlAZ22uV3W2XT4wZPws0bXP2mYpnQ>
    <xmx:ek0laypapGuvkJhvDGI2EKp13ykfw9UCmUqS9EI2TU8bTCbIKkvomA>
    <xmx:ek0layMcu9H169TBAgs871W8Xo0DL-bw9_uwSAIBAiikzRSdHh2FOg>
    <xmx:ek0la9hTAip5JxJAQ5sDFURHN3vuteAs2e7YW32YrW2hvONLnaaW8A>
    <xmx:ek0la9v7Fwlytfk7di5By1941LKe4xHoIYmkl-ULnb8HgK_dzavb7QIK>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 45D15780075; Fri, 18 Dec 2026 10:12:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A76Lf7sXhiFN
Date: Fri, 18 Dec 2026 10:12:38 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Greg KH" <greg@kroah.com>, "Mike Snitzer" <snitzer@kernel.org>
Cc: stable@vger.kernel.org, linux-nfs@vger.kernel.org,
 "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>
Message-Id: <8032ac28-50bd-4fef-831b-b3f63c14c45e@app.fastmail.com>
In-Reply-To: <2026121807-body-wildcat-dfd2@gregkh>
References: <20261217204309.93718-1-snitzer@kernel.org>
 <2026121807-body-wildcat-dfd2@gregkh>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in
 nfsd_unlink()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 18, 2026, at 2:50 AM, Greg KH wrote:
> On Thu, Dec 17, 2026 at 03:43:07PM -0500, Mike Snitzer wrote:
>> nfsd_unlink() looks up the entry to be removed, then collects the
>> parent directory's pre-operation attributes. When fh_fill_pre_attrs()
>> fails, the error path unlocks the directory but never drops the
>> reference that the lookup took on the entry.
>> 
>> fh_fill_pre_attrs() fails when getattr on the directory fails, for
>> instance with -EIO once the underlying filesystem has shut down. Each
>> REMOVE of an existing name then leaks a reference to that name's
>> dentry. The leaked reference pins no mount, so the exported
>> filesystem can still be unmounted, and generic_shutdown_super() then
>> finds the dentry in use (the last line only with
>> CONFIG_BUG_ON_DATA_CORRUPTION):
>> 
>>   BUG: Dentry ... still in use (1) [unmount of xfs dm-1]
>>   VFS: Busy inodes after unmount of dm-1 (xfs)
>>   kernel BUG at fs/super.c:647!
>> 
>> Drop the reference before taking the error path.
>> 
>> Upstream, commit bd6ede8a06e8 ("VFS/nfsd/cachefiles/ovl: introduce
>> start_removing() and end_removing()") removed this leak as part of a
>> larger rework that is not suitable for stable kernels.
>
> Why is that rework not ok?
>
>> Fixes: a332018a91c4 ("nfsd: handle failure to collect pre/post-op attrs more sanely")
>> Cc: stable@vger.kernel.org # v6.6+
>> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
>> ---
>> This is a stable-only fix: there is no upstream commit to backport.
>> Mainline does not have the leak since v6.19, where commit bd6ede8a06e8
>> ("VFS/nfsd/cachefiles/ovl: introduce start_removing() and
>> end_removing()") reworked nfsd_unlink() so that its error path ends in
>> end_removing(), which drops the dentry.  That rework belongs to a VFS
>> directory-locking series and is not suitable for stable.
>
> Again, why not?  How many patches is needed to do that?

This is the start_creating / end_creating series.

For 6.18.y, I'm estimating 8b45b9a88233, 4037d966f034, 7ab96df840e6,
bd6ede8a06e8, eeec741ee0df, 8c256fba2b46, and 24c975bbdd56.

For 6.12.y and 6.6.y, those plus several groundwork patches, and
would require significant testing.


-- 
Chuck Lever
