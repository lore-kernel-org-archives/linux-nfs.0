Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761685;
	b=wXN5r5jT3su/tnoh0PR+WhiRL030WJZpho9JHfKFhKRGEJ7Hm0uHFlwPA7NT2b4CKh/T
	 kbGmcTvqKv7ECuCL9ss9R84zyfzlIcfs7cQDo2JEe2fxryjZQYfcHcOJBEajrrGTbnYK3
	 jetwOvyfb6d6TTX9u4D7132VkSx1MXBo3JGr/+E7kag7v4+Pb9EUR7V2yygSmLPQWaiom
	 M4jJlA0Io+HlhAFjWtun//ijtgQmqkR1Ns1qH9xe/cuSSPco1T0mHyTSmW0+lDZPTYTTO
	 Sjg0CEafw6m+Lla3P6+DI4bYhWL5zGZ226PCCLRik8j52kpR1TNRia7f9pBLEvFI9EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761685;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=4QAXa89yyehHQbvmi2lPV4W5apr1nwDiaRezJrCKqHI=;
	b=OPFvaUv1KnGLuKd1Cwt2wuXDH2Oub6r7G/sUruwHyPzYN2qSkTOdG7ZvOf3cG6ZSFTJU
	 WIfU170qWg7njT6OkiHN14ZW1S3FnSZDBwq3X1HBJvixb3C2ut0wP/zlSOZAwlOxgIN9Y
	 k719uz1krjgar0Lu+tm02QdUTdOc+vjYGkInvChfbRIiek1Ei5Lbn6tZSm0YKKc9iUG94
	 NZu/E26k0kP+T5D9TDALxJE5wdlpm7wWJJcWyAyQ2IYtP6TF+P0FoPcZZGqsvCK2d23kX
	 dal0PP50C0KrQuu83qKZWl5HJhW1QIP0rRA7V/c8Br0bHILS/oSwhkdWsGHw6xITpZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXt22yjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E532606A31A;
	Sun, 20 Dec 2026 10:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXt22yjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483581F000D9;
	Sun, 20 Dec 2026 10:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761684;
	bh=4QAXa89yyehHQbvmi2lPV4W5apr1nwDiaRezJrCKqHI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OXt22yjdZo9LeZj6g7YnNU+ktrGm4L3pqhdkhBFoEGnVxs2xLEIbr/+RPLwYRVTt3
	 Cle7C5e95FUr5ia2ZGyylmaKfEPSQbCBH8H3T17S33ZZNa/gnYcEFo08DoxeYNzh80
	 T4G6yqCHGNUuFpovf8KQO7vAwa09ycxtHglbx/0wcPNuwSNKHdyPjFbBTser3O99gR
	 /ccZf1C5IV4o3ayOKmptJa+d5su2WbLn3WE0fg6VeFjfb2SXByh9Wc3wd9eJ/J4DiS
	 aHzTnAFQltH1KB3hasePYmsJ75OtOMHGyVCBvomZTFKEb13IPFtfhOvuaVtQnm5Dhd
	 BNg9nu08P607Q==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Stefan Metzmacher <metze@samba.org>
Cc: Bernard Metzler <bernard.metzler@linux.dev>, 
 Yunseong Kim <yunseong.kim@est.tech>, 
 Yunseong Kim <yunseong.kim@ericsson.com>, Jacob Moroni <jmoroni@google.com>, 
 Bart Van Assche <bvanassche@acm.org>, Sean Hefty <shefty@nvidia.com>, 
 Ammar Ratnani <ammrat13@gmail.com>, Chuck Lever <cel@kernel.org>, 
 Namjae Jeon <linkinjeon@kernel.org>, Paulo Alcantara <pc@manguebit.org>, 
 Li Xiasong <lixiasong1@huawei.com>, Trond Myklebust <trondmy@kernel.org>, 
 Trond Myklebust <trondmy@gmail.com>, Anna Schumaker <anna@kernel.org>, 
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Yue Haibing <yuehaibing@huawei.com>, 
 Zhang Changzhong <zhangchangzhong@huawei.com>, 
 Wei Yongjun <weiyongjun1@huawei.com>, 
 Tim Menninger <tmenninger@everpuredata.com>, linux-rdma@vger.kernel.org, 
 linux-nfs@vger.kernel.org, linux-cifs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <cover.1797450146.git.metze@samba.org>
References: <cover.1797450146.git.metze@samba.org>
Subject: Re: [PATCH v2 0/3] RDMA: revert the forced disconnect event,
 report a DREQ that can't be sent in ib_cm
Message-Id: <179776168041.39994.7942005707411697664.b4-ty@b4>
Date: Sun, 20 Dec 2026 12:14:40 +0200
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
X-Mailer: b4 0.17-dev-d2b70


On Wed, 16 Dec 2026 20:46:43 +0100, Stefan Metzmacher wrote:
> commit ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ
> fail") in v7.4-rc1 forces RDMA_CM_EVENT_DISCONNECTED whenever
> rdma_disconnect() can send neither a DREQ nor a DREP. That also happens
> for an active IB/RoCE connect that is still waiting for the REP, i.e.
> for a connection that was never established, and after a connect that
> already failed with RDMA_CM_EVENT_REJECTED or RDMA_CM_EVENT_UNREACHABLE,
> which RPC/RDMA doesn't expect, see:
> https://lore.kernel.org/linux-nfs/f491838c-f364-41a3-b886-ec75d281bf03@gmail.com/
> 
> [...]

Applied, thanks!

[1/3] Revert "RDMA/core: Force disconnect if DREP and DREQ fail"
      https://git.kernel.org/rdma/rdma/c/01900ffbde4101
[2/3] RDMA/cm: Report a DREQ that can't be sent as IB_CM_DREQ_ERROR
      https://git.kernel.org/rdma/rdma/c/6cf3e797b4e69b
[3/3] RDMA/cm: Use cm_queue_delayed_work() in the remaining places
      https://git.kernel.org/rdma/rdma/c/51d3bd983531ef

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

