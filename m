Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795901324;
	b=dgp0S84FWghEQBpnSeWfhR/51pqSmEywdTBG6MvY/13o1JWuatSfVB2q8zfJo4wv66gi
	 CGBHnQrCw8w9Tb1cy1mmkWL/5kbMoFH+ikOgD5U3DA/k79q6Ezx5SUpFlVj8loHFPG8DE
	 pcs26d10vJfSkNyH7qlLsfOdVFdYdCWrgWB+ebY791y1/W0+BmST/gIND2pgIwRzmr3sy
	 J3T2FMCo8Z3PcVDB2PtFLJFEcr/WFB6B0UyRZjRGt6dx3bilY3dOveA0mT9atNygsBMMR
	 ke9Ea4jDT9vEgWJvMo0XcFMICvY0bU6+9iVgmOHQxBcPzykTYlGKy6GLCFwgs7ttBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795901324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
	b=rMRpr8TplqYtayaXGCyOV/639bOkMvsg9+NflPWcinCFkkVw6resydt/gbLPHmo8vWiA
	 PDKBl0EwkVUtYQveW9Yk5AK83OBAFOpzLGe78iL+0uPJRajbXarnC2b7MWjqrlAnWcHfJ
	 Z5nmtBNyhAHNPvS0AZ5woFA3boH9leA6IyEpPySgQfsw1xds9co1H6bzM569CbuZviB9x
	 3vtw8FsIAeIaOKexr7eGohlTnoAX7JH/WyDRMZkE8vQ8zXlDuUbDAEVN9jW2fVW626eWh
	 +gYshkh5xx+PETBOYLWAO/Sds2Fi9JujiUdJ5bg+e3uJlvP/j71/ITWSDZIkBa0eCDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=eUk+ed5i;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AB3606A331
	for <linux-nfs@vger.kernel.org>; Sat, 28 Nov 2026 21:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AB3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=eUk+ed5i
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386d1859e1cso3389078eec.0
        for <linux-nfs@vger.kernel.org>; Sat, 28 Nov 2026 13:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1795901323; x=1796506123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
        b=eUk+ed5iedn+RHHuIC6Q0uQ79rjx4AhUEYOxxbnb/yq8+nWb5D4dgGoK9HJtEchFcl
         tUgG5IiLuqQqhKhN1af0PLHWlrNK4pGYRP4LgQuMakBrMDjNRYq+f3iG48hRShZRsdFO
         PgMjY7D+0KCUNpLEVD9Zj8o781sn5PzxAqCsKFz6uAXcANH32CEor8qSFNBm6RCOwEAR
         exlLMyZ6KxIfhZCs8AKON/w+zrWvvRQ7zdgalXZg+GUE0OGOIfiEMwYmffjNA02MRuUu
         6jAY2YzTfPyK36XxuNR02q8D9D9FoW8zBDDxndhOWLJCTQHgW5fyBZ4UQp3nNNPD+/Aj
         /EUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795901323; x=1796506123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
        b=uCxyoQ5vMtblzT4O2e/U1q6hyrT8iwR+byfB3YicLcOpyiPeWP1rYQvWxqlZpE247Y
         OHJ3Ry2vALvUy1HXk5jm/wHu00pYdl7jLhCm2eBW9OkNVhU/SclpOXycm0CYSQ/cGs3t
         vC78F/k/AFFxrJTZZ76bZdKkOAm1ZIA8W2zwWw8WLjlcUGOcHHJhAr0LesecOYTUEUDw
         +iWI74x1wIj5tCSLLh/aURbZAOs7fBCNib7p8I32AYTwhSaLzHSrppHJq3EKV1KxeMvL
         u7AGKIHu0u+sQ833YRoiK4vpPRhE6984AJzECHtBB+Dz8oInEj61i3MpGvlNPgCRu60g
         sb9w==
X-Forwarded-Encrypted: i=1; AL+hErH0bIAGn6MqQGJVUMX3dMeqbP6S5dpFO9vuEsjQdQTMdNrqMNz5KE4yLTPhJAUSN9ieUmqJFQ1ICAk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sX05+xsW2BziSe1mCqSRDobd+nU69qARBHwox9QOEmuop6FNt
	7B8+MPTvMYoVal3u+xAK6rs5xCspiIpGmnlWltES+g5t1W5/U02ceC3sspiz+vCcv41TkDwB9iW
	WeN78EK1pGqBYvXWM8ZFvSI5mIxLGw4GdmemRgJsGyaiR/+udnJXrkJUAVOZPFQl+m9t65Okx5R
	C8y6bjq2AhPSXfwNvurrhFkAkmqBwBQSEx84WE6YlES4ZBE5UC5GIghHUIOcL6PtxIJ0YWA+sFu
	U8Er/g62ezJGHFyzVtZg/idCus=
X-Gm-Gg: AZFdTZd+rBm8ZlWMEYz8VWbXOM8sWmBO0sW3yIZk780+TrpsTyOMuu++oy2bj56H85F
	coiL31bDiJk7cmLjKLJ2nYwMAUGFl+FQnzaBxEc5BqbT4sO2TqDKs9ZKUk02uMBtBLoAF5HS659
	+IU9b9cXxpDU6pBhAcqQTPGRNM7UnjgrQrCVDip0XP9P4OHFXbNp/UFI4mzDElzxV3PL19hDdf0
	RyQ5Wd7hSexnTrBg3I6j8spwVqz2ygJp9z6T3x4regfGnekvt8SAT4nODu7/oz4usWxMb5R7JSC
	0bqn6fq8rQS/1tsayTeBiVd+7E/E/iczaEe75Uelui37yFy4H99mKMIlA2sSubeueZQrYCOsnh2
	1AZirzP/rAZcOWJphll/8Sse9Ij4Wl7JLuJJeA5k=
X-Received: by 2002:a05:7301:dd8e:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-3866c8ebd4bmr26842985eec.12.1795901322397;
        Sat, 28 Nov 2026 13:28:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385617ecc68sm4318007eec.0.2026.11.28.13.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:28:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 5530134031C;
	Sat, 28 Nov 2026 13:28:41 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: Li Xiasong <lixiasong1@huawei.com>
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	yuehaibing <yuehaibing@huawei.com>,
	zhangchangzhong <zhangchangzhong@huawei.com>,
	"weiyongjun (A)" <weiyongjun1@huawei.com>
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Date: Sat, 28 Nov 2026 21:28:41 +0000
Message-ID: <20261128212841.2101295-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <3e8628bd-2171-4e70-b448-4feb8a7e9eba@huawei.com>
References: <3e8628bd-2171-4e70-b448-4feb8a7e9eba@huawei.com>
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

On Thu, Nov 26, 2026 at 08:20:21PM +0800, Li Xiasong wrote:
> On 11/26/2026 4:29 AM, tmenninger@purestorage.com wrote:
>>
>> I'm still working on a reproducer to give you a tested tag.
>>
>
> Thanks for working on a reproducer, Tim.

On v7.4-rc3, over pNFS/RDMA with one MDS and one DS, under sustained
reads, restarting the NFS service on the DS consistently produces this
on the first restart:

    refcount_t: underflow; use-after-free.
    WARNING: lib/refcount.c:37 at refcount_warn_saturate+0x68/0xb0, CPU#4: kworker/u385:28/21602
    ...
    Call Trace:
     <TASK>
     rpcrdma_ep_put+0xec/0x100 [rpcrdma]
     rpcrdma_xprt_disconnect+0x400/0x4c0 [rpcrdma]
     xprt_rdma_connect_worker+0xd4/0xe0 [rpcrdma]
     process_one_work+0x1cc/0x420
     worker_thread+0x1a8/0x330
     ? __pfx_worker_thread+0x10/0x10
     kthread+0x101/0x140
     ? __pfx_kthread+0x10/0x10
     ret_from_fork+0x2a5/0x360
     ? __pfx_kthread+0x10/0x10
     ret_from_fork_asm+0x1a/0x30
     </TASK>
    ---[ end trace 0000000000000000 ]---

After applying your series, I no longer see the underflow;
use-after-free. This is fixed by your third patch since the same WARNING
still appears if I apply only patches 1 and 2.

There's no device removal in this setup, so it's presumably the
teardown half. In the controlled run (3 below), the failed connect got
a DISCONNECTED event without a prior ESTABLISHED, so the put in the
DISCONNECTED handler had no matching get.

This one hits on an ordinary server restart. Since you're splitting the
teardown fix out for v4, could its commit message call out this
underflow on a failed connect, and could its Fixes: tag point at where
the failed-connect lifetime bug came from?  3/3 currently carries

  Fixes: 3f4eb9ff9234 ("xprtrdma: Handle device removal outside of the CM event handler")

which is the device-removal change (v6.11). If I'm reading the history
right, the unbalanced ESTABLISHED get / DISCONNECTED put came in v5.7
with

  e28ce90083f0 ("xprtrdma: kmalloc rpcrdma_ep separate from rpcrdma_xprt")

For the device-removal races the series describes, several thousand
unbind/rebind cycles with varying delays never hit the described bugs
on v7.4-rc3, so I threw claude at it.

I now have reproducers for the failures each patch addresses, and ran
them against the unpatched code, 1/3, 1-2/3 and 1-3/3. Each failure
reproduces until the patch that targets it is applied, and not after:

                                       v7.4-rc3  1/3   1-2/3   1-3/3
    registration vs. removal           FAIL      pass  pass    pass
    removal callback vs. unregister    FAIL      FAIL  pass    pass
    removal during a pending connect   FAIL      FAIL  FAIL    pass

This reproduced with rpcrdma.ko built out of tree for each variant, so
every run used the same kernel. NFSv4.1 pNFS flexfiles client with 16
RDMA data-server connections on mlx5 (RoCE). Removal was an unbind of
the mlx5_core.rdma.N auxiliary device from mlx5_ib.

Races 1 and 2 required a diagnostic patch with one-shot, time-limited
holds, placed only where the code can already sleep. Case 3 needed no
hold.

1) Registration vs. removal (1/3). I held one rpcrdma_rn_register()
   between the RPCRDMA_RD_F_REMOVING test and xa_alloc(), until
   rpcrdma_remove_one() finished its walk.

   Unpatched: the rn was published after the walk with REMOVING set.
   That endpoint was never notified, connected on the device being
   removed, and rpcrdma_remove_one() sat in wait_for_completion() until
   I forced the transports closed.

   With 1/3: remove_one blocked on rpcrdma_device_mutex for the hold,
   the rn was published before REMOVING was set, it was notified, and
   the unbind completed on its own.

2) Removal callback vs. unregister (2/3). I held the walk just before
   the first rn_done() call and force-closed that endpoint's transport.
   If the owner reaches its kfree() during the hold, the diagnostic
   patch quarantines the endpoint instead (poisons it, does not free
   it), so the walker can report instead of calling through it.

   Unpatched and 1/3: the owner unregistered the endpoint and reached
   the point where it would free it while the walker still held its
   rn, so rn_done() would have been called through freed memory.

   With 1-2/3: the close blocked in rpcrdma_rn_unregister() until the
   walk moved on, and the callback ran on a live endpoint.

3) Removal during a pending connect (3/3). I pointed one transport at
   an address that is routed over the RoCE port but never answers the
   CM REQ, waited for the connect worker to sleep in re_connect_wait
   (re_connect_status == 0), then unbound the device.

   Base through 1-2/3: the removal callback did not wake the worker.
   rpcrdma_remove_one() waited about 78s, until the CM reported
   UNREACHABLE. The failed connect then hit the same refcount underflow
   as above. A DEVICE_REMOVAL event was delivered to the destroyed
   endpoint, and its rdma_cm_id was never destroyed, so
   cma_process_remove() waited forever and the host needed a power
   cycle.

   With 1-3/3: the worker woke with -ENODEV within microseconds of the
   removal callback, remove_one finished in about half a second, and
   the device rebound normally.

I can post the diagnostic patch and scripts if they would be useful.
I'll rerun everything on v4 and add a formal Tested-by on each patch
then.

Thanks,
Tim
