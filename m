Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055086;
	b=OVM91YTCYCNb/L3F0JuNUGEIFyadaJqallOhRD5p2wSlonFfySSuLLGjl4LpwIqR/xm1
	 4vYZv+0OFRGyy+fSHP0ouqGW1e64XplCGdR45DBigAJs2I4ZItfBpTdoxRWgtusI0BnEX
	 5ClSL59nL1YWWpkaXyDqMPctbVB08eEAtTQaCkcHOuWAo4t6UatGe2Ro0awpx273G6kxq
	 9t1gs7dK+hQ2Ackg9b0oeJI1l0tP627OfnviORL4DBrK8URQYkvHoUmBYLHfCJEG6qcEX
	 k+hoytmv9OOSlz51ZqbxtzFfMnTfJzyWUFJXfMmZYfPi5cLC6ax1MgLhoRn8tTw4xyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XfABFStIbze1U5HjFcgX3jWJc/2B4w4nQrjPPbToKpU=;
	b=jMFMbUDml5RCstH1zdPpnhkzEuRb0NLaZvVJSnQ+wgFPbIkiYfHiSHMJnQKsgE8RQHew
	 RSg4n7MlYeFWGKDtXpheUUnUMPEzfZQdoXQFI8gvMc2Dc5rKYGDAuOhuo9nNNpf2fv7NM
	 WlEHvtwFFtd9f/FV61ynrMKO/Yz828FLEPAm4O+CGtzR3mfWBJ93WB7bPFumLAAd9e2NU
	 e8TZbzacH9XcjV4Iq8y+frJJhB/BXSd6gUD0CrCzPSN5z4lSBR1g86HahFIiwBwOZ/J55
	 7RWt4XNtk2VEBwr2IsUVcNYsLZZ5VNqn7FvjoB1N2YM2Jb39Dooki9QmQDwCLtG3ibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=hH+O7AUw;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C66606A32A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 16:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C66606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=hH+O7AUw
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so89026395e9.1
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 08:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796055084; x=1796659884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfABFStIbze1U5HjFcgX3jWJc/2B4w4nQrjPPbToKpU=;
        b=hH+O7AUwKxkl+SaEwDYaphjYNMGo4F0B2esr7D1AL0bI5MRVVUVOdxzEyCXEL0+yx1
         MFucfJT/Q/lC+WGIkBP5TaKK0yd3dzGmX8HtyOXCWbE5cNmOV2OHlLDCQLRGOMycqFCB
         7HOCSUu+hO2U7RCsPjQvxCDwVwi4GDK+p7VUqdHakEQcREXqu432SkKExMCY4zsXBEJr
         w098SOyc9Td566KmPtRj/08T4YQx49PqAje+M0cDiN1v15+M/IzKGC+x/T9OEaxnK2B7
         dQjohirVV8GOdP/z2soHRB04kzbQ+E7lP1g9OOv+EwDZZfsGdbmIGJ/ATIvca0ec/CHF
         ARRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055084; x=1796659884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfABFStIbze1U5HjFcgX3jWJc/2B4w4nQrjPPbToKpU=;
        b=bf6MqZ5IrfKo1VZL3GoRF+d3mymrQhDwpqrUm89sHj0uafflyZMsZYAeq6pUepCdmG
         sF8Ozn6pTHLgGcCjUqorwbk4WafFMsXkRJu3SZ8I44PKG5aGwl1SIjjv39EIEXMhr1B2
         EWCsL2c7oJjJLJEMGoTYxHXeNoBvs+x3b+wn4jXWUC8b7rIqSiK4uEMh0ONaYbrGJSxL
         40qhBt0rIvJFhxg6Mow7zi2yHaVxCP2ZtX7ajh2lPT8kkqe0NPc5t+XjDD/SMXItc3lR
         sVDcIxcg6Q+kd522PbN2Tsc0I2zRGxRtfgliUw8vXSU8i1olKQpO7sYELdwuaXaReZva
         cPUQ==
X-Gm-Message-State: APuU4Z+grjHrlU+5+l/3DLSaacr6V66FDSeIcf2VR2mU0fqnCvJnIsYx
	icvtfT9tjQ2ciDLi6XwBPtVhUNuYzK0nIGIIW1KPvHve/8vb3o3gbE7d2VRXogr6daR2+7aOHdd
	g6Br0
X-Gm-Gg: AZFdTZfVw3TmaA8Mv3D66OfuYd5CruE4ZO1G/sMbiSIwUvTw1Qq4QMAf6ExWvjTSMCV
	q9SaYsLIWIcP6HVpVdIs+TMrNYhU6AaDUjbEN5+FdcFZ4SaQ8jkYWY8YNy0vpKl2i1Rw+3WDeS/
	TTpIknMWh6daDmgRd4LfRDFKDzmOPTcpQmq9GavBqZRFkwUlLdD5TuV8A3EYBF7AVbcio/oHWk6
	NX6p9XCWSTGWIQdZeSyRdeWt9xMLiXPZDUP4sfme7emyRcZAkyzS4RnoEdTuPf+IUuSVACduadK
	0G7N/1u80da4uIEgDm4zDbp7GcL0IN9VGLJ4VvGjbHcZWB7Xlk8XAeJDHXFmHkfqnN+KBxzvwBf
	Lc3PJOklGD2d7hJUkyasHnUUQTaII6/6nff4NgmZcm6jl7aj3sSTwC/38emu9UaHHCWuyqZF25f
	546ybjATQMoZkL3CLEzPlq3FnmxY0J4K+HfyPMGIwjISbT+oRaX5ww1DPSOb2dlCjGp1ZOAwsl4
	JXe9hua2jMJph3sGbgeGTPRSzomuQ30XFG+YYPODfObSy0y/qOn59TGh0+8xNxw0XNVdK5cCMJW
	ekRUdViSgcjCBd2vIY/iFHW+iEjUPcMMlA1mpXUj6GtlPs4vhSO7XTp/mg==
X-Received: by 2002:a05:600d:9:b0:4bb:aa4f:c025 with SMTP id 5b1f17b1804b1-4bbaa4fc0f1mr280963375e9.1.1796055083729;
        Mon, 30 Nov 2026 08:11:23 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm61188151f8f.18.2026.11.30.08.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:11:23 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 0/5] NFS: O_DIRECT aio and io_uring support
Date: Mon, 30 Nov 2026 18:09:41 +0200
Message-ID: <20261130161103.1972677-1-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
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

From: Avi Kivity <avi@scylladb.com>

This series completes NFS client support for O_DIRECT writes.

Support was mostly there, but NFS did not communicate well with
aio and io_uring (IOCB_NOWAIT/FMODE_NOWAIT/FOP_DIO_PARALLEL_WRITE)
and scheduled work even when there was nothing to do. In addition,
the series prefers io_uring task_work to the knfsiod as this avoids
context switches.

Before the series, io_uring punted every write to its workqueues
(due to lack of NOWAIT support). Linux-aio initiated writes directly,
but all of them completed in knfsiod.

One thing is that task_work can now take the inode commit_mutex. It seems
benign to me.

Performance is up 16-64% against loopback knfsd on tmpfs. Detailed
results (written by AI) are available [1], both fio and my target
application, ScyllaDB.

DisclAImer: Claude wrote the patches, I reviewed them to the best of
       my ability. I have kernel experience but not in NFS.

[1] https://gist.github.com/avikivity/110cfc22f2c5381e473423437e9ca210

Avi Kivity (5):
  nfs: complete direct writes inline when nothing is left to do
  nfs: run the direct write completion tail from task_work
  nfs: honour IOCB_NOWAIT in nfs_file_direct_write()
  nfs: advertise FMODE_NOWAIT on writable files
  nfs: set FOP_DIO_PARALLEL_WRITE

 fs/nfs/dir.c      |   4 ++
 fs/nfs/direct.c   | 118 ++++++++++++++++++++++++++++++++++++++++++++--
 fs/nfs/file.c     |  26 ++++++----
 fs/nfs/internal.h |   2 +
 fs/nfs/nfs4file.c |   5 +-
 fs/nfs/pnfs.h     |  19 ++++++++
 6 files changed, 160 insertions(+), 14 deletions(-)

-- 
2.56.1

