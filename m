Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037348;
	b=LCsHvfrgjb82xytcbelXHutT5cAIDmJ68gjMX6CG3tGJUNoynFPUrrDQdsq/tI9XU02H
	 z2eMCr9ab9ijh1foDT4ZADj9vEypC976LMCDAGTabolEeZ0+Bf7cuqqbshIicY18qNJL0
	 25QFxwoFpk/D2PrARbbAhdSp1dgylYc/Oaf3JvDRN8FBgSPbez0aV3Hp5RCCyVexeX5TT
	 8y5HdLYI/+UOxevzlnkU8m7QF+nrmXHeGXaDSsZdQjMT0ZkXR9eeoVHlf0ry2sUz68Dib
	 5JXmVSVKDiAfZvHpS/6n9D/SSex7j4mewRL3ZfmPCVo6dsRxUW8xGV/XoGGgdkN8lWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037348;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Q7ymAezgrCecCIOWnFsyt56uZlu3fpD/o8J3xxDrfME=;
	b=TbccgvTlSNoXn0no5Km+LUKE7eYDtFy/fwlBdk4jjE6sn4X7a8iyO/04dMR4CY2VY7ZH
	 nKilsL6fcdB0n7HiJj75drUaAF6FdsVcOqVM2k7sLbpAxPSFLfYuaHhY73SDP0bcY1GFR
	 vUO1svc1AvSMCFGGNlnp0PiYpTbvaUHVSShGeNHSTGg+Oh2E7X0WfH9n/ZOHGxvXwX0ol
	 ABl/leea17smwqjZf04rjz7B5fWh5f+olyBVd0zL4y7Xx2asiEogu1Dh0tkFDSBvA6U5v
	 eB3v/l5Lr5YisqyKXFSlmc5du56DW1i4u88l9tt8XfCuTQC+EGsVRxs6IZSGGPLI2kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkNRjBao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCCF606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 14:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkNRjBao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9682E1F000DC;
	Wed, 23 Dec 2026 14:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037347;
	bh=Q7ymAezgrCecCIOWnFsyt56uZlu3fpD/o8J3xxDrfME=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=kkNRjBaosJXMoGexK/cyHTc37C+gL78kPRokec46e+vDsyv6rPDppcjjnOx59x+bR
	 OGCV0URUEdHOK4KqPP4nALTiqGBmiN6Tj23NiOwbSgUbUCELmnsWqWKozFGSn3QYGH
	 76WXD6nE6libNJO5dGx7B+qBewPenK8a8z+9Z48ubyhv1hBsBN52nG+M1rnLKnPZNQ
	 ocRkiMmAYiJxLOQVAKBks/JnWs3t3dCf/hvV9QdTuWZmHnAZBYTUCOjaxpmJISVwb9
	 BeMePSwBSMLVHI4R2nD8spGOOvDX2jjSe5M4kkujkfI+qecs39J82H0vkprO4BWjst
	 NYFgEwDG1JGKw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id E3289F40066;
	Wed, 23 Dec 2026 09:49:06 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 09:49:06 -0500
X-ME-Sender: <xms:Yt8rawezcE-ubvZ4wjQFFGv4Tk430MjJoHbzGZNkbps80p6g83AMHg>
    <xme:Yt8ra9BX1wsvGgFy3mTWYuMZBaT0cVW0ecLMaY3i62CL2XWktn-F21kbx_-ZlkmEt
    hQbbQZfRXgCUQVek_iNcBfZuGHIjWEXdREmQKOcnnvMQ5NnXzANCFQ>
X-ME-Proxy-Cause: dmFkZTFW91yNTPVrx3eab0Lgzg01u3oxY+bhIeWR5Wy+BvGKdXm93gfMCA6YEwtUSrD8sn
    980KPA/qlF/NBrXTfPXxPKxlwK0D3W263nKixv+0Ja2aImdnlPadBDWexzrjS56ProDwyG
    cvtKpXAtZvcQCrQjUTVxfP2HJDj6S0O1m5x8qcWa5hb13jbPekBcTxBIJ7lvytloOcyBSy
    i/sSLYZLyp0vdgEoE7qHCe8t51zWib7tTWMRuDYAUUkcmyXBn94dW1uOIRlwN5ohdbrK1w
    ioZ1XUGov0jbnGBsvgG0YN7vsuS94+CJpSpztecXpcNVzOzm3Sp8xlHXCttk7YKpVP4sYK
    i/Y6UnnJzCZQT2N4PES79e3QqWLnRWn6noJpW4dz0gUfJhtdTaNqNw2Om9EAUUGbPU8+Zs
    xxAF0eeXqm7zwaeHxmM6QSlUQotxCYzWcVZsySk7NJ8FpwbNOnJ5bl5JoEZC0NEXr/p/+u
    qdHQ7Q6wNwxxQ/SHLodTbIVqFL/kVBOaL/WwliiTPOt5tcdck5BffdPq5WAfe/6BWKMVyc
    w9LIVNEOuOIKUd3UTk2tmFHb8R8n8PFDLz4KI+H670esVnMePioWMdJeoceOmxdeYrzIVF
    ISBI2MSAGEgjEdV9QcErsejtacQuF2ajFoLhQE6SDuu/qxpfm/RAmREjV3Vw
X-ME-Proxy: <xmx:Yt8ra6v2Sc0jjcnv0NnaOPuWWjnd8wGr1s2UlQF8y_YWPIDZ8ld3ZQ>
    <xmx:Yt8ra_5eYZ3YcV2vu3dA-byzQrI9pIG_vM2tlSwr57odUggf6qZPgQ>
    <xmx:Yt8ra2ei_ByJMi9SVO9VA8qih4r9ROxAxyfgLTHVqCmVMinygEYBJg>
    <xmx:Yt8ra8yWOdJRjmj0lzxgATxl_kd8CSdMipMO81uL16_rrnJQ9mPYDA>
    <xmx:Yt8ra7-1tp_K3MvIyB8Dp7lDKu7qhXiGST_8DG_8-rV-LNhCeT_9yIAf>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id BFC8C780070; Wed, 23 Dec 2026 09:49:06 -0500 (EST)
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
Date: Wed, 23 Dec 2026 09:48:46 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Greg KH" <greg@kroah.com>, "Mike Snitzer" <snitzer@kernel.org>
Cc: stable@vger.kernel.org, linux-nfs@vger.kernel.org,
 "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>
Message-Id: <5d95ddc2-2a4e-486a-ac36-42d532b426b4@app.fastmail.com>
In-Reply-To: <93c8176f-7d08-4c26-9c87-f814d89e3eb3@app.fastmail.com>
References: <20261217204309.93718-1-snitzer@kernel.org>
 <2026121807-body-wildcat-dfd2@gregkh>
 <8032ac28-50bd-4fef-831b-b3f63c14c45e@app.fastmail.com>
 <93c8176f-7d08-4c26-9c87-f814d89e3eb3@app.fastmail.com>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in
 nfsd_unlink()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 18, 2026, at 10:17 AM, Chuck Lever wrote:
> On Fri, Dec 18, 2026, at 10:12 AM, Chuck Lever wrote:
>> On Fri, Dec 18, 2026, at 2:50 AM, Greg KH wrote:
>>> On Thu, Dec 17, 2026 at 03:43:07PM -0500, Mike Snitzer wrote:
>>>> nfsd_unlink() looks up the entry to be removed, then collects the
>>>> parent directory's pre-operation attributes. When fh_fill_pre_attrs()
>>>> fails, the error path unlocks the directory but never drops the
>>>> reference that the lookup took on the entry.
>>>> 
>>>> fh_fill_pre_attrs() fails when getattr on the directory fails, for
>>>> instance with -EIO once the underlying filesystem has shut down. Each
>>>> REMOVE of an existing name then leaks a reference to that name's
>>>> dentry. The leaked reference pins no mount, so the exported
>>>> filesystem can still be unmounted, and generic_shutdown_super() then
>>>> finds the dentry in use (the last line only with
>>>> CONFIG_BUG_ON_DATA_CORRUPTION):
>>>> 
>>>>   BUG: Dentry ... still in use (1) [unmount of xfs dm-1]
>>>>   VFS: Busy inodes after unmount of dm-1 (xfs)
>>>>   kernel BUG at fs/super.c:647!
>>>> 
>>>> Drop the reference before taking the error path.
>>>> 
>>>> Upstream, commit bd6ede8a06e8 ("VFS/nfsd/cachefiles/ovl: introduce
>>>> start_removing() and end_removing()") removed this leak as part of a
>>>> larger rework that is not suitable for stable kernels.
>>>
>>> Why is that rework not ok?
>>>
>>>> Fixes: a332018a91c4 ("nfsd: handle failure to collect pre/post-op attrs more sanely")
>>>> Cc: stable@vger.kernel.org # v6.6+
>>>> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
>>>> ---
>>>> This is a stable-only fix: there is no upstream commit to backport.
>>>> Mainline does not have the leak since v6.19, where commit bd6ede8a06e8
>>>> ("VFS/nfsd/cachefiles/ovl: introduce start_removing() and
>>>> end_removing()") reworked nfsd_unlink() so that its error path ends in
>>>> end_removing(), which drops the dentry.  That rework belongs to a VFS
>>>> directory-locking series and is not suitable for stable.
>>>
>>> Again, why not?  How many patches is needed to do that?
>>
>> This is the start_creating / end_creating series.
>>
>> For 6.18.y, I'm estimating 8b45b9a88233, 4037d966f034, 7ab96df840e6,
>> bd6ede8a06e8, eeec741ee0df, 8c256fba2b46, and 24c975bbdd56.
>>
>> For 6.12.y and 6.6.y, those plus several groundwork patches, and
>> would require significant testing.
>
> Plus I expect these older two kernels would not be clean backports.

Hi Greg, where do we stand with this?

Applying those seven patches to v6.18 might work, but the older two
LTS kernels should get Mike's surgical fix, IMO.


-- 
Chuck Lever
