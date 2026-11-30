Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014218;
	b=lI1rydL4advqeSAPkJ5kgUx7nXgEuOETMiLWL6SixiTeYNQGNmMW148gckHWER0LcDD4
	 2weceVLWNniNBnC/yzkU8XelCbrVGBWgmASZhS/fnjavoyoy/bnOd5r48KNx0gTI9c/Ta
	 nxF9dEpXzK+K6ntCWHZVHkMUVDuVUbe2fa1vL9xfrfgzAs1C2xupowMEygA6OtrUt4tdp
	 fsLJoIsQnpkVl3TA8zzCW30+JV4K1aK2aXGGPNBn/MCPDmVlaxrzYtIWlXCXbLf1wivXz
	 pBRHhOMLVwJ4uvBSz5uRdRvyaaRVytfcYXCP94P1x1I9NLC7BdK7WhWZuwFG+pVndxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
	b=QdBaV5vUkSJqTxXefTg9W+VHTC8Kbbutp7NE6FCMOx6j4taOvzuN7VXJE5eiHX+TaVhu
	 lIjNK4CRSi7gUOARPEwfiUSHZ7tlSzQh3VdFKQDSp6PKu6QBEaXHR/ngXJt+a9szKNAiE
	 BMBzHMco5EESZYydNlgCKWWmhV2ee1zc1E7mCr3vHku7HwUslH9bkUQetFH43nZrYVR3P
	 d3coQ6+pSvsKeXFlc+onyJ+2dq+XuFiyCW+ikVhRVgrHBatHdCIATDXV9yuMls5cZq5lk
	 qt22zm1HzaG9hNUe8JjxM68o0AfXPNmhFnzIWYI/sFr11feoHfdYx0ILcEsdInOrIgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iME4c+ea;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFC1606A325
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 04:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFC1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iME4c+ea
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b589050416so3451940c88.0
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 20:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014217; x=1796619017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
        b=iME4c+eayH1KVjUIZnDUTXr5MEiLM54onBTm0OLZq++H3T0lVK4oNkFHhaxedVqYeD
         1YP48ssCcQZ3RbpUoJS1fL/ra0srnTu4pKZxDAnJB/XfpLBAZCzoPWLlv90a2PuzFPL5
         M0E2sL228iLDxPEwkbArZfFrs+b3HaJulYXtQYh6uld6pLuLbS3ih3Vr2K59qZe/WJJv
         60Isn05sTDBkimlwxwRcr2VmoSXJq6xC5OlkaqRSjwiz7pPvr1rLV4d3tyLO8VqlAjet
         iMvf59kkMjp0MxHYoo6l0V5cXwplbsMGAZKEiECOb0eKAQjz5td8VVZH5jc6K0PUpgxY
         cXCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014217; x=1796619017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
        b=OGvbRYf3DkMTNP8xw1PbWBEVsWsWp3qH9OYRVJI8A3X/346d4Bx4iEQmect6J8ANns
         VqvVANlL9QLfK5gDu+oWkSFM36YAffMacqeZtnmACKmmgb8f/XP+qaPVamfPfAJ3d9Py
         Ax+aL4jL206VB3/xTE5OVszHvKG5Ztq37M8ww03dE5viYCXmp1o7yEFMhVNKS1TCgQPj
         8BtjOffjOHgexI8VeA7wwwCtQoxIP7wu1l9CE+XcTeGcol0eOzsQm6ktQ0QzR9oHpK2Z
         3kasmAWkouG99U1xTiIOpwjVlxYutXkEKC7q0m/1gORgA6y85HprCDREnZU8Qzc0ex6j
         sxJQ==
X-Gm-Message-State: APuU4Z94ri+JV8kGBW4SjTVd3k0QJ4f8fYZjBrM9ujLSexgokvauzeUM
	VZ34EVYdogB3tyIQWJoiBsRj1b5kjFQFn4bJQ96i9Q4HiqsYpNwwGZXENHYzyg==
X-Gm-Gg: AZFdTZeO5FvM4wbH47P0YWM8z7y+DgyIC2M8vmH862fKY6+Ehc193pStpAMkcRv5+1Z
	A0Ul6AF0WBahSUg0Pi93N0FBo4xWv7D6cgxD/mcpU5mUaZybCnIQ4J2Mzxs2N8NqDFIMxkA20yS
	Y+QRlJ4bqIe3k+PA7dQtJ9X28AxbKnlxxKtuUXbT4epTJ94LXnoDtEiEknJK4d9zFVo47RibOnb
	583F4QLlrBO850YRvAXCTDcAJvRdA/dYUUi1gOahBim7JTUw2e2125ZuZNSXqAf4pS2E233nECA
	R7bDO6da9n/vSY1QjWKWBJ7LV3K/39yRRdkT6ropfUlIngtVx7XfMmF5gwCdiAcfMehTxlE/xaC
	zbuaizlZ/C/hz4agxn3ivfAY3yZVTYGtsPBskos4k1Zq7wyfUeEorHf/DPYfnLaAjT2awjy2ogX
	NOP7hTSircMd+9o/SHXEcACUnlj8VVy5eSe0lxQYcYNCjDCCkQzYyXhMJEVq5F77EDFAfB25mXQ
	YJuCgMR7KMFqyRO85nobgJvFV41uxoUJlgupgwDIzLQSFoo+B9ue7CcR2RMEoaqtfcBr+UCQ7YQ
	Kta//luCLnUkYzNh0UuVmlPPmTsLfDVcGO/WSbLocFYEj5A7vMchY0iZoSmfwu3ZrtcIsQVBh51
	XP2Chr5pF+y2jYA==
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr32678822eec.22.1796014217017;
        Sun, 29 Nov 2026 20:50:17 -0800 (PST)
Received: from youngkk-vm.localdomain (67.216.200.102.16clouds.com. [67.216.200.102])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm55485359eec.17.2026.11.29.20.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:50:16 -0800 (PST)
From: Cheng Yongkang <teel4res@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] NFS: defer access-cache entry and group_info free past RCU
Date: Sun, 29 Nov 2026 20:50:09 -0800
Message-Id: <20261130045009.3414328-1-teel4res@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <7efff03de5428b1f203e1d5d44aafcba547cfed9.camel@kernel.org>
References: <20261026105230.1150218-1-teel4res@gmail.com> <7efff03de5428b1f203e1d5d44aafcba547cfed9.camel@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 2026-11-28 at 20:06 -0500, Trond Myklebust wrote:
>> +	INIT_RCU_WORK(&entry->rcu_work, nfs_access_free_entry_work);
>> +	queue_rcu_work(nfsiod_workqueue, &entry->rcu_work);
>
> Why is this a workqueue job and not just an RCU callback?

There is no need for one.  I assumed put_group_info() could not run
from an RCU callback because groups_free() uses kvfree(), but kvfree()
may be called in interrupt context: vfree() hands the area to
vfree_atomic() there.  put_cred_rcu() already drops a group_info
reference from an RCU callback.

I'll send a v3 that frees the entry with call_rcu() and leaves struct
nfs_access_entry unchanged.

Thanks,
Cheng
