Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223728;
	b=LgIfeUAe0fS8dd2xC9LFoLpRdKD2j9WbWyKBcB/bhfPk7y0G5Wn+od59A3oQ/0lEedQr
	 G+atmQ9MGGrptT0mqNEcRkHqjBTjhENx7vQKDwRaqCss7nrW9aDoPj3Xbxy79iSYxALR/
	 rytLxKzs6Dy87JXGrTnX1MLHzt86HclIs++FZgTThTNMbRO3Fyv1GNqZojqqLcxGBJGTL
	 fHKnvToYshsUI22DThRxfnL7lP4AbLWDksp6TYJezxrkNpkdPY7HYIpzCjKjngVluAJQw
	 Dd17VqcKKBHWQeXmhY+hfc58sK6aQbHztylCgfwsKIK9pvmTV95lt7NNUeC5HKL4YIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223728;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=gQkb5jEAtCVNOzZdxitb6eMtKecA0rDZxuEVQ92QDI0=;
	b=OddDLcsDfkarsUyqP87kxN1Td9UmqxUmNZAug4vv4zZwkVIxausTmypS22f7B5bFKGDc
	 KAdTndEMxyH5S3zPlSuNCndXav5aXZyIsWw+aAZ0sLiGpvJORspwsfmh/rYSunFKZsoIa
	 dfy6StWpNGX19Fw7idEtvJHQuzZstFxr5lczHNHYAWOXQTValxafZKTpcJsDipBgcqEFm
	 Qaq/GfiUc4JLbHTUzM+g6yE50hcOJdQXcfeto5yxfBda3IV9JcJ1zcFTZ3Up1anUjW3BF
	 NGOjf3kQ+jINELOdCPz458s3bBw+OnXJ4lGihUyXBTuVg6MIttydgBjcCLdOj0TK2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH+Vo6b+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902A4606A31A
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 15:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH+Vo6b+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14251F00893;
	Wed,  2 Dec 2026 15:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223728;
	bh=gQkb5jEAtCVNOzZdxitb6eMtKecA0rDZxuEVQ92QDI0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JH+Vo6b+7/oN6gLKFklbJFEev9Iull6+D6CvKyuUcfrEWCqad7uPbXuqh4vu1qyBR
	 IVWpR07RlZGV+uhqoQLDSPxwmjQJxK1AbSwEnbcm1fGGie2cHOxdJH8nZL7dOMjmML
	 MDK/3Lk6QOHHdj/Txzb5K++VA48QnMtWNplC62vm5BsbdiOc8Ei3iekqCeNNCzACxh
	 5G/KWNYSiURsqVSjSVYGsF7lmy33hnTMTa+fRBUimPnjOsvn00JiwbEUgJCYnhJT6C
	 K32Fx+Gig7DGVtSOmQ19MVkWqEV07JIE/6Gf8SqJ4VGjc0euzAPjwfePGb3TNzMv6q
	 VQZXCtnuATl1A==
Message-ID: <111419a96c1e94ab8b153151adb275a9389f6d87.camel@kernel.org>
Subject: Re: [PATCH nfs-utils v2] mountd: fetch root filehandles over netlink
From: Jeff Layton <jlayton@kernel.org>
To: Steve Dickson <steved@redhat.com>, Scott Mayhew <smayhew@redhat.com>
Cc: Ben Coddington <bcodding@hammerspace.com>, linux-nfs@vger.kernel.org
Date: Wed, 02 Dec 2026 10:02:02 -0500
In-Reply-To: <21709f6d-cf0e-4df2-924b-362141aab7ad@redhat.com>
References: <20261021-nfsd-filehandle-get-v2-1-a317c596c9e6@kernel.org>
	 <21709f6d-cf0e-4df2-924b-362141aab7ad@redhat.com>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 09:56 -0500, Steve Dickson wrote:
>=20
> On 10/21/26 7:44 AM, Jeff Layton wrote:
> > Try NFSD_CMD_FILEHANDLE_GET first in cache_get_filehandle(), falling
> > back to /proc/fs/nfsd/filehandle when netlink is unavailable or the
> > kernel predates the new command. Remember an -EOPNOTSUPP so older
> > kernels don't pay a failed netlink round trip on every MNT. Sync the
> > bundled nfsd_netlink.h with the new command and attributes, and
> > require them in the configure probe.
> >=20
> > Signed-off-by: Jeff Layton <jlayton@kernel.org>
> > ---
> > This version just adds a minor optimization when netlink isn't
> > available. This is the userland piece of the kernel patchset here:
> > https://lore.kernel.org/linux-nfs/20261020-nfsd-filehandle-get-v1-1-8c5=
4f625800b@kernel.org/
> > ---
> > Changes in v2:
> > - Stop trying FILEHANDLE_GET after the first -EOPNOTSUPP
> > - Link to v1: https://patch.msgid.link/20261020-nfsd-filehandle-get-v1-=
1-9161873b43b6@kernel.org
> > ---
> >   configure.ac                    |   2 +-
> >   support/export/cache.c          | 171 +++++++++++++++++++++++++++++++=
+++++----
> >   support/include/lockd_netlink.h |   1 +
> >   support/include/nfsd_netlink.h  |  15 +++-
> >   4 files changed, 171 insertions(+), 18 deletions(-)
> >=20
> > diff --git a/configure.ac b/configure.ac
> > index 76d7b72fa9d4..2c13292961bf 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -283,7 +283,7 @@ AC_CHECK_HEADERS(linux/nfsd_netlink.h)
> >  =20
> >   # ensure the system netlink headers have the latest features
> >   AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[#include <linux/nfsd_netlink.h>]=
],
> > -			                   [[int foo =3D NFSD_A_SERVER_SOCK_USERSPACE_RPCBI=
ND;]])],
> > +			                   [[int foo =3D NFSD_CMD_FILEHANDLE_GET;]])],
> >   			   [AC_DEFINE([USE_SYSTEM_NFSD_NETLINK_H], 1,
> >   				      ["Use system's linux/nfsd_netlink.h"])])
> >   AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[#include <linux/lockd_netlink.h>=
]],
> > diff --git a/support/export/cache.c b/support/export/cache.c
> > index 2724dd3befbb..3c7ee9f90ac1 100644
> > --- a/support/export/cache.c
> > +++ b/support/export/cache.c
> > @@ -4128,30 +4128,135 @@ int cache_export(nfs_export *exp, char *path)
> >   	return cache_export_ent(buf, sizeof(buf), domain, &exp->m_export, pa=
th);
> >   }
> >  =20
> > -/**
> > - * cache_get_filehandle - given an nfs_export, get its root filehandle
> > - * @exp: target nfs_export
> > - * @len: length of requested file handle
> > - * @p: NUL-terminated C string containing export path
> > +struct filehandle_get_data {
> > +	struct nfs_fh_len	*fh;
> > +	int			got_reply;
> > +	int			kern_err;
> > +	int			done;
> > +};
> > +
> > +static int filehandle_get_valid_cb(struct nl_msg *msg, void *arg)
> > +{
> > +	struct filehandle_get_data *data =3D arg;
> > +	struct genlmsghdr *gnlh =3D nlmsg_data(nlmsg_hdr(msg));
> > +	struct nlattr *tb[NFSD_A_FILEHANDLE_MAX + 1];
> > +	int len;
> > +
> > +	if (nla_parse(tb, NFSD_A_FILEHANDLE_MAX,
> > +		      genlmsg_attrdata(gnlh, 0),
> > +		      genlmsg_attrlen(gnlh, 0), NULL) < 0 ||
> > +	    !tb[NFSD_A_FILEHANDLE_HANDLE]) {
> > +		data->kern_err =3D -EBADMSG;
> > +		return NL_SKIP;
> > +	}
> > +
> > +	len =3D nla_len(tb[NFSD_A_FILEHANDLE_HANDLE]);
> > +	if (len <=3D 0 || len > NFS3_FHSIZE) {
> > +		data->kern_err =3D -EBADMSG;
> > +		return NL_SKIP;
> > +	}
> > +
> > +	memset(data->fh->fh_handle, 0, sizeof(data->fh->fh_handle));
> > +	memcpy(data->fh->fh_handle,
> > +	       nla_data(tb[NFSD_A_FILEHANDLE_HANDLE]), len);
> > +	data->fh->fh_size =3D len;
> > +	data->got_reply =3D 1;
> > +	return NL_SKIP;
> > +}
> > +
> > +static int filehandle_get_ack_cb(struct nl_msg *UNUSED(msg), void *arg=
)
> > +{
> > +	struct filehandle_get_data *data =3D arg;
> > +
> > +	data->done =3D 1;
> > +	return NL_STOP;
> > +}
> > +
> > +static int filehandle_get_error_cb(struct sockaddr_nl *UNUSED(nla),
> > +				   struct nlmsgerr *nlerr, void *arg)
> > +{
> > +	struct filehandle_get_data *data =3D arg;
> > +
> > +	data->kern_err =3D nlerr->error;
> > +	data->done =3D 1;
> > +	return NL_STOP;
> > +}
> > +
> > +/*
> > + * Fetch an export's root filehandle over netlink.
> >    *
> > - * Returns pointer to NFS file handle of root directory of export
> > + * Returns 0 with @fh filled in, -EOPNOTSUPP when the running kernel
> > + * does not implement FILEHANDLE_GET, or another negative errno.
> > + */
> > +static int nl_cache_filehandle(char *domain, char *path, int len,
> > +			       struct nfs_fh_len *fh)
> > +{
> > +	struct filehandle_get_data data =3D { .fh =3D fh };
> > +	struct nl_msg *msg;
> > +	struct nl_cb *cb;
> > +	int ret;
> > +
> > +	msg =3D cache_nl_new_msg(nfsd_nl_family, NFSD_CMD_FILEHANDLE_GET, 0);
> > +	if (!msg)
> > +		return -ENOMEM;
> > +
> > +	if (nla_put_string(msg, NFSD_A_FILEHANDLE_DOMAIN, domain) < 0 ||
> > +	    nla_put_string(msg, NFSD_A_FILEHANDLE_PATH, path) < 0 ||
> > +	    nla_put_u32(msg, NFSD_A_FILEHANDLE_MAXSIZE, len) < 0) {
> > +		nlmsg_free(msg);
> > +		return -ENOMEM;
> > +	}
> > +
> > +	cb =3D nl_cb_alloc(NL_CB_DEFAULT);
> > +	if (!cb) {
> > +		nlmsg_free(msg);
> > +		return -ENOMEM;
> > +	}
> > +
> > +	nl_cb_set(cb, NL_CB_VALID, NL_CB_CUSTOM, filehandle_get_valid_cb, &da=
ta);
> > +	nl_cb_set(cb, NL_CB_ACK, NL_CB_CUSTOM, filehandle_get_ack_cb, &data);
> > +	nl_cb_err(cb, NL_CB_CUSTOM, filehandle_get_error_cb, &data);
> > +
> > +	ret =3D nl_send_auto(nfsd_nl_cmd_sock, msg);
> > +	nlmsg_free(msg);
> > +	if (ret < 0) {
> > +		nl_cb_put(cb);
> > +		return ret;
> > +	}
> > +
> > +	while (!data.done) {
> > +		ret =3D nl_recvmsgs(nfsd_nl_cmd_sock, cb);
> > +		if (ret < 0)
> > +			break;
> > +	}
> > +	nl_cb_put(cb);
> > +
> > +	if (data.kern_err)
> > +		return data.kern_err;
> > +	if (!data.got_reply)
> > +		return ret < 0 ? ret : -EIO;
> > +	return 0;
> > +}
> > +
> > +/*
> > + * Fetch an export's root filehandle via /proc, for kernels that preda=
te
> > + * FILEHANDLE_GET.
> >    *
> > - * {
> > - *   echo $domain $path $length
> > + * {
> > + *   echo $domain $path $length
> >    *   read filehandle <&0
> >    * } <> /proc/fs/nfsd/filehandle
> >    */
> > -struct nfs_fh_len *
> > -cache_get_filehandle(nfs_export *exp, int len, char *p)
> > +static int proc_cache_filehandle(nfs_export *exp, int len, char *p,
> > +				 struct nfs_fh_len *fh)
> >   {
> > -	static struct nfs_fh_len fh;
> >   	char buf[RPC_CHAN_BUF_SIZE], *bp;
> >   	int blen, f;
> >  =20
> >   	f =3D open("/proc/fs/nfsd/filehandle", O_RDWR);
> >   	if (f < 0) {
> >   		f =3D open("/proc/fs/nfs/filehandle", O_RDWR);
> > -		if (f < 0) return NULL;
> > +		if (f < 0) return -1;
> >   	}
> >  =20
> >   	bp =3D buf, blen =3D sizeof(buf);
> > @@ -4161,18 +4266,52 @@ cache_get_filehandle(nfs_export *exp, int len, =
char *p)
> >   	qword_addeol(&bp, &blen);
> >   	if (blen <=3D 0 || cache_write(f, buf, bp - buf) !=3D bp - buf) {
> >   		close(f);
> > -		return NULL;
> > +		return -1;
> >   	}
> >   	bp =3D buf;
> >   	blen =3D cache_read(f, buf, sizeof(buf));
> >   	close(f);
> >  =20
> >   	if (blen <=3D 0 || buf[blen-1] !=3D '\n')
> > -		return NULL;
> > +		return -1;
> >   	buf[blen-1] =3D 0;
> >  =20
> > -	memset(fh.fh_handle, 0, sizeof(fh.fh_handle));
> > -	fh.fh_size =3D qword_get(&bp, (char *)fh.fh_handle, NFS3_FHSIZE);
> > +	memset(fh->fh_handle, 0, sizeof(fh->fh_handle));
> > +	fh->fh_size =3D qword_get(&bp, (char *)fh->fh_handle, NFS3_FHSIZE);
> > +	return 0;
> > +}
> > +
> > +/**
> > + * cache_get_filehandle - given an nfs_export, get its root filehandle
> > + * @exp: target nfs_export
> > + * @len: length of requested file handle
> > + * @p: NUL-terminated C string containing export path
> > + *
> > + * Returns pointer to NFS file handle of root directory of export
> > + *
> > + * The handle is fetched over netlink whenever the command socket is u=
p
> > + * and the kernel implements FILEHANDLE_GET, and via /proc otherwise.
> > + */
> > +struct nfs_fh_len *
> > +cache_get_filehandle(nfs_export *exp, int len, char *p)
> > +{
> > +	static struct nfs_fh_len fh;
> > +	/* Remembered so older kernels don't pay a netlink round trip per MNT=
 */
> > +	static bool nl_unsupported;
> > +	int err;
> > +
> > +	if (nfsd_nl_cmd_sock && !nl_unsupported) {
> > +		err =3D nl_cache_filehandle(exp->m_client->m_hostname, p,
> > +					  len, &fh);
> > +		if (!err)
> > +			return &fh;
> > +		if (err !=3D -EOPNOTSUPP)
> > +			return NULL;
> > +		nl_unsupported =3D true;
> > +	}
> > +
> > +	if (proc_cache_filehandle(exp, len, p, &fh) < 0)
> > +		return NULL;
> >   	return &fh;
> >   }
> >  =20
> > diff --git a/support/include/lockd_netlink.h b/support/include/lockd_ne=
tlink.h
> > index 21c65aec3bc6..2d766a0fa6ea 100644
> > --- a/support/include/lockd_netlink.h
> > +++ b/support/include/lockd_netlink.h
> > @@ -2,6 +2,7 @@
> >   /* Do not edit directly, auto-generated from: */
> >   /*	Documentation/netlink/specs/lockd.yaml */
> >   /* YNL-GEN uapi header */
> > +/* To regenerate run: tools/net/ynl/ynl-regen.sh */
> >  =20
> >   #ifndef _UAPI_LINUX_LOCKD_NETLINK_H
> >   #define _UAPI_LINUX_LOCKD_NETLINK_H
> > diff --git a/support/include/nfsd_netlink.h b/support/include/nfsd_netl=
ink.h
> > index 400322857d16..dcd2126d848b 100644
> > --- a/support/include/nfsd_netlink.h
> > +++ b/support/include/nfsd_netlink.h
> > @@ -51,7 +51,9 @@ enum nfsd_xprtsec_mode {
> >   };
> >  =20
> >   /*
> > - * Constraints that apply to an rpcbind registration.
> > + * Constraints that apply to an rpcbind registration. no-udp means the=
 kernel
> > + * would not have registered this program and version over UDP, so the=
 caller
> > + * must skip the udp and udp6 netids for it.
> >    */
> >   enum nfsd_rpcbind_flags {
> >   	NFSD_RPCBIND_FLAGS_NO_UDP =3D 1,
> > @@ -278,6 +280,16 @@ enum {
> >   	NFSD_A_SERVER_STATS_MAX =3D (__NFSD_A_SERVER_STATS_MAX - 1)
> >   };
> >  =20
> > +enum {
> > +	NFSD_A_FILEHANDLE_DOMAIN =3D 1,
> > +	NFSD_A_FILEHANDLE_PATH,
> > +	NFSD_A_FILEHANDLE_MAXSIZE,
> > +	NFSD_A_FILEHANDLE_HANDLE,
> > +
> > +	__NFSD_A_FILEHANDLE_MAX,
> > +	NFSD_A_FILEHANDLE_MAX =3D (__NFSD_A_FILEHANDLE_MAX - 1)
> > +};
> > +
> >   enum {
> >   	NFSD_CMD_RPC_STATUS_GET =3D 1,
> >   	NFSD_CMD_THREADS_SET,
> > @@ -298,6 +310,7 @@ enum {
> >   	NFSD_CMD_UNLOCK_FILESYSTEM,
> >   	NFSD_CMD_UNLOCK_EXPORT,
> >   	NFSD_CMD_SERVER_STATS_GET,
> > +	NFSD_CMD_FILEHANDLE_GET,
> >  =20
> >   	__NFSD_CMD_MAX,
> >   	NFSD_CMD_MAX =3D (__NFSD_CMD_MAX - 1)
> >=20
> > ---
> > base-commit: 9b32b60f7b7b9e79df9e3650ec1b90df354fe61a
> > change-id: 20261020-nfsd-filehandle-get-10e251a13cef
> >=20
> > Best regards,
> This commit no longer applies due to:
>=20
> commit a431a45bc3b17da50f8854f85729444840631dbc
> Author: Jeff Layton <jlayton@kernel.org>
> Date:   Fri Nov 13 10:35:38 2026 -0500
>=20
>      exportfs/mountd/exportd: get export features from the netlink policy
>=20
> steved.
>=20

I think you want to have a look at the series Scott sent yesterday. It
cleans up a problematic patch merge and should add this patch back in
the proper way.

Let me know if you still need me to resend.

Cheers,
--=20
Jeff Layton <jlayton@kernel.org>
