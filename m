Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336866;
	b=V9uxVDTs6Y8QrXFhekm8cjGkxfWfy8vPLeQtmRSfjAeDXdEASv6G7w66fh7cKotGsXWA
	 TRxLraCLDsXC+IHgXWi7AAvQewHqiGRez2Ac2ozDpWk28gxgQ2tEzBOhvicsAE4IJVmo0
	 m3Xcx9dd2F4VUMHlZXVFDR1Q+EwA62rbz7TzuL/hRUvsnjTlE89WNgpeMK3tjxdIDd8vS
	 5dB2wB2ZCCMYEOehTfIMOAA/+n2o4t7ZDvbaX9HmpYyz+cXNYvYa5v2ATPuxwewAuO7yd
	 PnssN7+2hps8TJCpFpqW3A2btw2/5UEeCqrt4VMKppN+yFouv54fIubt2M0qgij/lyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336866;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=2zLg9vjR+tTOD9WD/YndV/A/9etLDO926InUQQWSVGs=;
	b=KIF2r3sT2keLamI3OeO1H/E4DahBcF2BYVru8QB5Mn17x22s6l3BV1E1lncOFp5RKRNh
	 cz7yFNtNwywOIdEPC2gzd72fmDJofx8bYuUnSjKIp/pFSyyR8eYNB0jDsReKfDqbE4oHW
	 C5hPP7L/4TAMI3P5QLnodZmOaC93MIhCiQmlPoiTIwrWPlJkxaQchoIEY+DD4buPgqrQP
	 a9e7BrVZcKVKPblZXKbM3leBTDbJKYc7a8gasV4PiZ4hftok1w8pr+aaSskBhjSHWKFIk
	 4rQ9Fw5L16l5WfgwVmY9Zpg1rpr/WSoR8bIVyIdZUyyaLgu75w7Uc5TlEjoFw3ksdHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EJjOfC3o;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EJjOfC3o;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C5C606A322
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 22:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EJjOfC3o;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EJjOfC3o
Received: from kunlun.suse.cz (unknown [IPv6:2a07:de40:b306:2000::2])
	by smtp-out2.suse.de (Postfix) with ESMTP id E8DBE1FB6B;
	Thu,  3 Dec 2026 22:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796336864; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=2zLg9vjR+tTOD9WD/YndV/A/9etLDO926InUQQWSVGs=;
	b=EJjOfC3oThIIm644SeM3QsbB8A7Bu9KPxIOGLWH3++DWZTZH/bsbK6dwlqGe8jRULANz+k
	flYWz1DIMqd5jfaivbtR9hRlLD+0FLZXlTf1gUnzD8jqs9uXRDJBVNrjq3Vq0k0dgL43U7
	i16JHmsYPkE80K1FtoJwxrqhdl4kDRI=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=EJjOfC3o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796336864; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=2zLg9vjR+tTOD9WD/YndV/A/9etLDO926InUQQWSVGs=;
	b=EJjOfC3oThIIm644SeM3QsbB8A7Bu9KPxIOGLWH3++DWZTZH/bsbK6dwlqGe8jRULANz+k
	flYWz1DIMqd5jfaivbtR9hRlLD+0FLZXlTf1gUnzD8jqs9uXRDJBVNrjq3Vq0k0dgL43U7
	i16JHmsYPkE80K1FtoJwxrqhdl4kDRI=
From: Anthony Iliopoulos <ailiop@suse.com>
To: Steve Dickson <steved@redhat.com>
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH] nfsidmap: remove obsolete gums mapping support
Date: Thu,  3 Dec 2026 23:27:19 +0100
Message-ID: <20261203222719.119039-2-ailiop@suse.com>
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
X-Spamd-Result: default: False [-3.89 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_SPAM_SHORT(2.92)[0.973];
	HFILTER_HOSTNAME_UNKNOWN(2.50)[];
	ONCE_RECEIVED(1.20)[];
	DWL_DNSWL_LOW(-1.00)[suse.com:dkim];
	RDNS_NONE(1.00)[];
	MID_CONTAINS_FROM(1.00)[];
	HFILTER_HELO_IP_A(1.00)[kunlun.suse.cz];
	NEURAL_HAM_LONG(-1.00)[-0.998];
	R_MISSING_CHARSET(0.50)[];
	HFILTER_HELO_NORES_A_OR_MX(0.30)[kunlun.suse.cz];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DIRECT_TO_MX(0.00)[git-send-email 2.56.1];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_ZERO(0.00)[0];
	DNSWL_BLOCKED(0.00)[2a07:de40:b306:2000::2:from];
	URIBL_BLOCKED(0.00)[nsswitch.la:url,libnfsidmap.la:url,suse.com:email,suse.com:dkim,kunlun.suse.cz:helo,umich.edu:email,static.la:url,regex.la:url,umich_ldap.la:url,configure.ac:url,gums.la:url];
	FROM_EQ_ENVFROM(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,suse.com:dkim,gums.la:url]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -3.89
X-Spam-Level: 
X-Rspamd-Queue-Id: E8DBE1FB6B

Remove all related code which has not been compilable for a while, since
some of the its dependencies (specifically the legacy prima library) are
not available anymore and it is at this point unmaintained.

Signed-off-by: Anthony Iliopoulos <ailiop@suse.com>
---
 configure.ac                 |   8 -
 support/nfsidmap/Makefile.am |  10 +-
 support/nfsidmap/gums.c      | 787 -----------------------------------
 3 files changed, 1 insertion(+), 804 deletions(-)
 delete mode 100644 support/nfsidmap/gums.c

diff --git a/configure.ac b/configure.ac
index 03ef1d24b714..3760e9ba8258 100644
--- a/configure.ac
+++ b/configure.ac
@@ -550,14 +550,6 @@ fi
 AM_CONDITIONAL(ENABLE_LDAP, test "x$have_ldap" = "xyes")
 AM_CONDITIONAL(ENABLE_LDAP_SASL, test "x$have_ldap_sasl" = "xyes")
 
-dnl Should we build gums mapping library?
-AC_ARG_ENABLE([gums],
-        [AS_HELP_STRING([--enable-gums],[Enable support for the GUMS mapping library @<:@default=false@:>@])])
-if test "x$enable_gums" = "xyes" ; then
-        AC_DEFINE([ENABLE_GUMS], 1, [Enable GUMS mapping library support])
-fi
-AM_CONDITIONAL(ENABLE_GUMS, test "x$enable_gums" = "xyes")
-
 dnl Where do the Plugins live
 AC_ARG_WITH(pluginpath,
     [AS_HELP_STRING([--with-pluginpath=/foo],[Causes the library to look in /foo instead of /usr/lib/libnfsidmap for plugins
diff --git a/support/nfsidmap/Makefile.am b/support/nfsidmap/Makefile.am
index b2db18f1b970..e3249477993f 100644
--- a/support/nfsidmap/Makefile.am
+++ b/support/nfsidmap/Makefile.am
@@ -9,16 +9,11 @@ UMICH_LDAP_LIB = umich_ldap.la
 else
 UMICH_LDAP_LIB = 
 endif
-if ENABLE_GUMS
-GUMS_MAPPING_LIB = gums.la
-else
-GUMS_MAPPING_LIB =
-endif
 if ENABLE_LDAP_SASL
 KRB5_GSS_LIB=-lgssapi_krb5
 endif
 lib_LTLIBRARIES = libnfsidmap.la
-pkgplugin_LTLIBRARIES = nsswitch.la static.la regex.la $(UMICH_LDAP_LIB) $(GUMS_MAPPING_LIB)
+pkgplugin_LTLIBRARIES = nsswitch.la static.la regex.la $(UMICH_LDAP_LIB)
 
 # Library versioning notes from:
 #  http://sources.redhat.com/autobook/autobook/autobook_91.html
@@ -52,9 +47,6 @@ umich_ldap_la_SOURCES = umich_ldap.c nfsidmap_common.c
 umich_ldap_la_LDFLAGS = -module -avoid-version
 umich_ldap_la_LIBADD = -lldap $(KRB5_GSS_LIB) ../../support/nfs/libnfsconf.la
 
-gums_la_SOURCES = gums.c
-gums_la_LDFLAGS = -module -avoid-version
-
 man3_MANS = nfs4_uid_to_name.3
 man5_MANS	= idmapd.conf.5
 include_HEADERS = nfsidmap.h nfsidmap_plugin.h
diff --git a/support/nfsidmap/gums.c b/support/nfsidmap/gums.c
deleted file mode 100644
index e94a4c500ee9..000000000000
--- a/support/nfsidmap/gums.c
+++ /dev/null
@@ -1,787 +0,0 @@
-/*
- *  gums.c
- *
- *  Copyright (c) 2004 The Regents of the University of Michigan.
- *  All rights reserved.
- *
- *  Olga Kornievskaia <aglo@umich.edu>
- *
- *  Redistribution and use in source and binary forms, with or without
- *  modification, are permitted provided that the following conditions
- *  are met:
- *
- *  1. Redistributions of source code must retain the above copyright
- *     notice, this list of conditions and the following disclaimer.
- *  2. Redistributions in binary form must reproduce the above copyright
- *     notice, this list of conditions and the following disclaimer in the
- *     documentation and/or other materials provided with the distribution.
- *  3. Neither the name of the University nor the names of its
- *     contributors may be used to endorse or promote products derived
- *     from this software without specific prior written permission.
- *
- *  THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
- *  WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
- *  MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
- *  DISCLAIMED. IN NO EVENT SHALL THE REGENTS OR CONTRIBUTORS BE LIABLE
- *  FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
- *  CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
- *  SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
- *  BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
- *  LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING
- *  NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
- *  SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
- */
-
-#include <sys/types.h>
-#include <errno.h>
-#include <unistd.h>
-#include <stdlib.h>
-#include <string.h>
-#include <pwd.h>
-#include <grp.h>
-#include <err.h>
-#include <syslog.h>
-#include "nfsidmap.h"
-#include "nfsidmap_plugin.h"
-
-#include <voms_apic.h>
-
-#include <prima_logger.h>
-#include <prima_soap_client.h>
-#include <prima_saml_support.h>
-
-#define DEFAULT_PRIMA_CONF_LOCATION "/etc/grid-security/prima-authz.conf"
-#define DEFAULT_VOMSDIR "/etc/grid-security/vomsdir"
-#define DEFAULT_CADIR "/etc/grid-security/certificates"
-#define X509_DN_SIZE 1024
-
-//#define DEBUG_PRINT_VOMS
-
-#define USING_TEST_PROGRAM
-#ifdef USING_TEST_PROGRAM
-nfs4_idmap_log_function_t idmap_log_func = printf;
-int idmap_verbosity = 10;
-#endif
-
-/*
- * GUMS Translation Methods
- *
- */
-
-/* global variables. voms/gums configuration attributes*/
-static char prima_conf[] = DEFAULT_PRIMA_CONF_LOCATION;
-typedef struct _plugin_config_params {
-	char *saml_schema_dir;
-	int   saml_log_level;
-	char *server_cert;
-	char *server_key;
-	char *ca_dir;
-	char *gums_server_location;
-	char *voms_dir;
-} plugin_config_params;
-plugin_config_params conf;
-
-#ifdef VOMS_BUG
-static void my_VOMS_Delete(struct voms *v)
-{
-	int i;
-
-	if (!v) return;
-	if (v->user)
-		free(v->user);
-	if (v->server)
-		free(v->server);
-	if (v->fqan) {
-		for (i = 0; v->fqan[i] != NULL; i++)
-			free(v->fqan[i]);
-		free(v->fqan);
-	}
-	free(v);
-}
-
-static struct voms *my_VOMS_Copy(struct voms *v, int *err)
-{
-	struct voms *cv;
-	int i;
-
-	cv = calloc(1, sizeof(struct voms));
-	if (cv == NULL)
-		goto out;
-	cv->user = strdup(v->user);
-	if (cv->user == NULL)
-		goto out;
-	cv->server = strdup(v->server);
-	if (cv->server == NULL)
-		goto out;
-	for (i = 0; v->fqan[i] != NULL; i++) {
-		if (v->fqan[i] == NULL)
-			break;
-	}
-	cv->fqan = calloc(i+1, sizeof(char *));
-	if (cv->fqan == NULL)
-		goto out;
-	cv->fqan[i] = NULL;
-	for (i = 0; v->fqan[i] != NULL; i++) {
-		cv->fqan[i] = strdup(v->fqan[i]);
-		if (cv->fqan[i] == NULL)
-			goto out;
-	}
-	return cv;
-out:
-	if (cv)
-		my_VOMS_Delete(cv);
-
-	return NULL;
-}
-#endif
-
-
-#ifdef DEBUG_PRINT_VOMS
-void printvoms(struct voms *v)
-{
-  int j;
-
-  printf("SIGLEN: %d\nUSER: %s\n", v->siglen, v->user);
-  printf("UCA: %s\nSERVER: %s\n", v->userca, v->server);
-  printf("SCA: %s\nVO: %s\n", v->serverca, v->voname);
-  printf("URI: %s\nDATE1: %s\n", v->uri, v->date1);
-  printf("DATE2: %s\n", v->date2);
-
-  switch (v->type) {
-  case TYPE_NODATA:
-    printf("NO DATA\n");
-    break;
-  case TYPE_CUSTOM:
-    printf("%*s\n", v->datalen - 10, v->custom);
-    break;
-  case TYPE_STD:
-    j = 0;
-    while (v->std[j]) {
-      printf("GROUP: %s\nROLE: %s\nCAP: %s\n",v->std[j]->group,
-             v->std[j]->role,v->std[j]->cap);
-      j++;
-    }
-  }
-}
-
-void print(struct vomsdata *d)
-{
-  struct voms **vo = d->data;
-  struct voms *v;
-  int k = 0;
-
-  while(vo[k]) {
-    v = vo[k++];
-    printf("%d *******************************************\n",k);
-    printvoms(v);
-  }
-
-  if (d->workvo)
-    printf("WORKVO: %s\n", d->workvo);
-
-  if (d->extra_data)
-    printf("EXTRA: %s\n", d->extra_data);
-}
-#endif
-
-static void free_plugin_config_params()
-{
-	if (conf.saml_schema_dir)
-		free(conf.saml_schema_dir);
-	conf.saml_schema_dir = NULL;
-	if (conf.server_cert)
-		free(conf.server_cert);
-	conf.server_cert = NULL;
-	if (conf.server_key)
-		free(conf.server_key);
-	conf.server_key = NULL;
-	if (conf.ca_dir)
-		free(conf.ca_dir);
-	conf.ca_dir = NULL;
-	if (conf.voms_dir)
-		free(conf.voms_dir);
-	conf.voms_dir = NULL;
-}
-
-static int validate_plugin_config_params()
-{
-	if (conf.saml_schema_dir == NULL ||
-		conf.server_cert == NULL ||
-		conf.server_key == NULL ||
-		conf.gums_server_location == NULL)
-		return -1;
-
-	if (conf.ca_dir == NULL) {
-		conf.ca_dir = strdup(DEFAULT_CADIR);
-		if (conf.ca_dir == NULL)
-			return -1;
-	}
-	if (conf.voms_dir == NULL) {
-		conf.voms_dir = strdup(DEFAULT_VOMSDIR);
-		if (conf.voms_dir == NULL)
-			return -1;
-	}
-	return 0;
-}
-
-static int gums_init(void)
-{
-	FILE *f = NULL;
-	int ret = -1, i = 0;
-	char buf[512], type[128], value[256];
-	char *alt_conf = NULL;
-
-	alt_conf = nfsidmap_config_get("GUMS", "Conf_File");
-	if (alt_conf == NULL)
-		f = fopen(prima_conf, "r");
-	else
-		f = fopen(alt_conf, "r");
-	if (f == NULL)
-		goto out;
-
-	while (fgets(buf, 512, f)) {
-		i = 0;
-		while(buf[i] == ' ' || buf[i] == '\t')
-			i++;
-		if (buf[i] == '#' || buf[i] == '\0' || buf[i] == '\n')
-			continue;
-		if (sscanf(&buf[i], "%127s%255s",type,value) < 2) {
-			IDMAP_LOG(0, ("ERROR: malformed line: %s\n", &buf[i]));
-			goto out;
-		}
-		IDMAP_LOG(1, ("PRIMA conf: type=%s value=%s\n", type, value));
-		if (strncmp(type, "imsContact", 10) == 0) {
-			conf.gums_server_location = strdup(value);
-		} else if (strncmp(type, "serviceCert", 11) == 0) {
-			conf.server_cert = strdup(value);
-		} else if (strncmp(type, "serviceKey", 10) == 0) {
-			conf.server_key = strdup(value);
-		} else if (strncmp(type, "caCertDir", 9) == 0) {
-			conf.ca_dir = strdup(value);
-		} else if (strncmp(type, "samlSchemaDir", 13) == 0) {
-			conf.saml_schema_dir = strdup(value);
-		} else if (strncmp(type, "logLevel", 8) == 0) {
-			if (strncmp(value, "debug", 5) == 0)
-				conf.saml_log_level = PRIMA_LOG_DEBUG;
-			else if (strncmp(value, "error", 5) == 0)
-				conf.saml_log_level = PRIMA_LOG_ERROR;
-			else if (strncmp(value, "none", 4) == 0)
-				conf.saml_log_level = PRIMA_LOG_NONE;
-			else
-				conf.saml_log_level = PRIMA_LOG_INFO;
-		}
-	}
-
-	if (validate_plugin_config_params() != 0)
-		goto out;
-
-	ret = 0;
-out:
-	if (f)
-		fclose(f);
-	if (ret)
-		free_plugin_config_params();
-
-	return ret;
-}
-
-static int retrieve_attributes(X509 *cert, STACK_OF(X509) *cas,
-			       struct voms **attrs)
-{
-	int ret = -1, err = 0;
-	struct vomsdata *vd = NULL;
-
-	vd = VOMS_Init(conf.voms_dir, conf.ca_dir);
-	if (vd == NULL) {
-		IDMAP_LOG(0, ("VOMS_Init failed\n"));
-		return -1;
-	}
-	ret = VOMS_Retrieve(cert, cas, RECURSE_CHAIN, vd, &err);
-	if (err) {
-		char *err_msg;
-		err_msg = VOMS_ErrorMessage(vd, err, NULL, 0);
-		if (err == VERR_NOEXT)
-			ret = 0;
-		else
-			IDMAP_LOG(0, ("VOMS error %s\n", err_msg));
-		goto out;
-	} else if (ret) {
-		struct voms *v, *v2;
-#ifdef DEBUG_PRINT_VOMS
-		print(vd);
-#endif
-		v = VOMS_DefaultData(vd, &err);
-		if (err == VERR_NONE) {
-#ifdef DEBUG_PRINT_VOMS
-			printvoms(v);
-			while (v->fqan[i] != NULL)
-				IDMAP_LOG(1, ("user's fqan: %s\n", v->fqan[i++]));
-#endif
-#ifdef VOMS_BUG
-			v2 = my_VOMS_Copy(v, &err);
-#else
-			v2 = VOMS_Copy(v, &err);
-#endif
-			if (v2 == NULL) {
-				IDMAP_LOG(0, ("VOMS_Copy failed err=%d\n", err));
-				goto out;
-			}
-			*attrs = v2;
-		}
-	}
-	ret = 0;
-out:
-	if (vd)
-		VOMS_Destroy(vd);
-	return ret;
-}
-
-static int get_server_dn(unsigned char **server_dn)
-{
-	BIO *tmp = NULL;
-	X509 *cert = NULL;
-	int ret = -1;
-	char dn[X509_DN_SIZE];
-
-	tmp = BIO_new(BIO_s_file());
-	if (tmp == NULL)
-		goto out;
-
-	ret = BIO_read_filename(tmp, conf.server_cert);
-	if (ret == 0) {
-		ret = errno;
-		goto out;
-	}
-
-	cert = (X509 *) PEM_read_bio_X509(tmp, NULL, NULL, NULL);
-	if (cert == NULL)
-		goto out;
-
-	X509_NAME_oneline(X509_get_subject_name(cert), dn, sizeof(dn));
-
-	*server_dn = strdup(dn);
-	if (*server_dn == NULL)
-		goto out;
-
-	ret = 0;
-out:
-	if (tmp)
-		BIO_free(tmp);
-	if (cert)
-		X509_free(cert);
-
-	return ret;
-}
-
-static int create_saml_request(char *dn, struct voms *attrs, char **saml_req)
-{
-	int ret = -1, i;
-	char *req = NULL;
-	unsigned char *server_dn = NULL;
-	prima_saml_fqans fqans;
-
-	IDMAP_LOG(2, ("create_saml_request start\n"));
-	ret = initPrimaSAMLFQANs(&fqans);
-	if (ret) {
-		IDMAP_LOG(0, ("initPrimaSAMLFQANs failed with %d\n", ret));
-		goto out;
-	}
-
-	if (attrs) {
-		for (i = 0; attrs->fqan[i] != NULL; i++) {
-			ret = addPrimaSAMLFQAN(&fqans, attrs->server, attrs->fqan[i]);
-			IDMAP_LOG(1, ("addPrimaSAMLFQAN returned %d\n", ret));
-		}
-		dn = attrs->user;
-	} else
-		IDMAP_LOG(1, ("No VOMS attributes present in the cert\n"));
-
-	if (get_server_dn(&server_dn) != 0)
-		goto out;
-	req = createSAMLQueryAndRequest(server_dn, dn, &fqans);
-	if (req == NULL) {
-		IDMAP_LOG(0, ("createSAMLQueryAndRequest failed to create "
-			"SAML request\n"));
-		goto out;
-	}
- 	IDMAP_LOG(1, ("SAML Request %s\n", req));
- 
-	ret = 0;
-	*saml_req = req;
-out:
-	cleanupPrimaSAMLFQANs(&fqans);
-
-	if (server_dn)
-		free(server_dn);
-
-	IDMAP_LOG(2, ("create_saml_request returning %d\n", ret));
-	return ret;
-}
-
-static int process_parameters(extra_mapping_params **ex, X509 **user_cert,
-				STACK_OF(X509) **user_chain)
-{
-
-	int ret = -1, i;
-	X509 *cert = NULL, *x;
-	STACK_OF(X509) *chain = NULL;
-	unsigned char *p;
-
-	if (ex[0]->content_type != X509_CERT)
-		return -1;
-
-	/* get user's x509 certificate */
-	p = ex[0]->content;
-	cert = d2i_X509(NULL, &p, ex[0]->content_len);
-	if (cert == NULL)
-		goto out;
-
-	/* get user's other certificates */
-	chain = sk_X509_new_null();
-	if (chain == NULL)
-		goto out;
-	for (i = 1; ex[i] != NULL; i++) {
-		if (ex[i]->content_type != X509_CERT)
-			continue;
-		p = ex[i]->content;
-		x = d2i_X509(NULL, &p, ex[i]->content_len);
-		if (x == NULL)
-			goto out;
-		sk_X509_push(chain, x);
-	}
-	ret = 0;
-
-	*user_cert = cert;
-	*user_chain = chain;
-out:
-	if (ret) {
-		int num;
-		if (cert)
-			X509_free(cert);
-		if (chain)
-			sk_X509_pop_free(chain, X509_free);
-	}
-
-	return ret;
-}
-
-struct pwbuf {
-        struct passwd pwbuf;
-        char buf[1];
-};
-
-static int translate_to_uid(char *local_uid, uid_t *uid, uid_t *gid)
-{
-	int ret = -1;
-	struct passwd *pw = NULL;
-	struct pwbuf *buf = NULL;
-	size_t buflen = get_pwnam_buflen();
-
-	buf = malloc(sizeof(*buf) + buflen);
-	if (buf == NULL)
-		goto out;
-
-	ret = getpwnam_r(local_uid, &buf->pwbuf, buf->buf, buflen, &pw);
-	if (pw == NULL) {
-		IDMAP_LOG(0, ("getpwnam: name %s not found\n", local_uid));
-		goto out;
-	}
-	*uid = pw->pw_uid;
-	*gid = pw->pw_gid;
-
-	ret = 0;
-out:
-	if (buf)
-		free(buf);
-	return ret;
-}
-
-static int translate_to_gid(char *local_gid, uid_t *gid)
-{
-	struct group *gr = NULL;
-	struct group grbuf;
-	char *buf = NULL;
-	size_t buflen = get_grnam_buflen();
-	int ret = -1;
-
-	do {
-		buf = malloc(buflen);
-		if (buf == NULL)
-			goto out;
-
-		ret = -getgrnam_r(local_gid, &grbuf, buf, buflen, &gr);
-		if (gr == NULL && !ret)
-			ret = -ENOENT;
-		if (ret == -ERANGE) {
-			buflen *= 2;
-			free(buf);
-		}
-	} while (ret == -ERANGE);
-
-	if (ret)
-		goto out;
-
-	*gid = gr->gr_gid;
-
-	ret = 0;
-out:
-	if (buf)
-		free(buf);
-	return ret;
-}
-
-static int gums_gss_princ_to_ids(char *secname, char *princ,
-				uid_t *uid, uid_t *gid,
-				extra_mapping_params **ex)
-{
-	int ret = -1, size, i;
-	X509 *cert = NULL;
-	STACK_OF(X509) *cas = NULL;
-	char dn[X509_DN_SIZE];
-	struct voms *attrs = NULL;
-	char *saml_req = NULL, *saml_resp = NULL;
-	int saml_result;
-	char *local_uid = NULL, *local_gid = NULL, *p;
-
-	/* accept only spkm3 translations */
-	if (strcmp(secname, "spkm3"))
-		return -EINVAL;
-
-	/* must supply either a DN and/or at least 1 binary blob */
-	if (princ == NULL && (ex == NULL || (ex && ex[0] == NULL)))
-		return -EINVAL;
-
-	/* process extra parameters */
-	if (process_parameters(ex, &cert, &cas) != 0)
-		goto out;
-
-	IDMAP_LOG(1, ("Processing name translation of client\n"));
-	X509_NAME_oneline(X509_get_subject_name(cert), dn, sizeof(dn));
-	IDMAP_LOG(1, ("DN=%s\n", dn));
-	size = sk_X509_num(cas);
-	IDMAP_LOG(1, ("Including following CAs (%d)\n", size));
-	for (i=0; i < size; i++) {
-		X509_NAME_oneline(X509_get_subject_name(sk_X509_value(cas, i)),
- 					dn, sizeof(dn));
-		IDMAP_LOG(1, ("DN=%s\n", dn));
-	}
-
-	/* retrieve VOMS attributes */
-	if (retrieve_attributes(cert, cas, &attrs) != 0)
-		goto out;
-	if (attrs == NULL)
-		X509_NAME_oneline(X509_get_subject_name(cert), dn, sizeof(dn));
-
-	/* initialize SAML library */
-	if (initPrimaSAMLSupport(conf.saml_schema_dir,
-			conf.saml_log_level) != 0) {
-		IDMAP_LOG(0, ("initPrimaSAMLSupport failed\n"));
-		goto out;
-	}
-
-	/* create SAML request */
-	if (create_saml_request(dn, attrs, &saml_req) != 0)
-		goto out;
-
-	/* contact GUMS server */
-	saml_resp = queryIdentityMappingService(conf.gums_server_location,
-			saml_req, conf.server_cert, conf.server_key,
-			conf.ca_dir);
-	if (saml_resp != NULL) {
-		saml_result = processResponse(saml_resp, saml_req, &local_uid,
-						&local_gid);
-		IDMAP_LOG(1, ("processResponse returned %d\n", saml_result));
-		if (saml_result || local_uid == NULL) {
-			IDMAP_LOG(0, ("processResponse failed to return "
-					"local id\n"));
-			ret = -ENOENT;
-			goto out;
-		}
-		IDMAP_LOG(1, ("GUMS returned uid=%s gid=%s\n", local_uid,
-			local_gid));
-	}
-
-	/* translate account name to uid */
-	if (translate_to_uid(local_uid, uid, gid))
-		goto out;
-	if (local_gid)
-		if (translate_to_gid(local_gid, gid))
-			goto out;
-
-	ret = 0;
-out:
-	if (cert)
-		X509_free(cert);
-
-	if (cas)
-		sk_X509_pop_free(cas, X509_free);
-
-	if (attrs)
-#ifdef VOMS_BUG
-		my_VOMS_Delete(attrs);
-#else
-		VOMS_Delete(attrs);
-#endif
-
-	if (saml_req)
-		free(saml_req);
-
-	if (saml_resp)
-		free(saml_resp);
-
-	cleanupPrimaSAMLSupport();
-
-	return ret;
-}
-
-struct trans_func gums_trans = {
-	.name		= "gums",
-	.init		= gums_init,
-	.princ_to_ids	= gums_gss_princ_to_ids,
-	.name_to_uid	= NULL,
-	.name_to_gid	= NULL,
-	.uid_to_name	= NULL,
-	.gid_to_name	= NULL,
-	.gss_princ_to_grouplist = NULL,
-};
-
-struct trans_func *libnfsidmap_plugin_init()
-{
-	return (&gums_trans);
-}
-
-#ifdef USING_TEST_PROGRAM
-static STACK_OF(X509) *load_chain(char *certfile)
-{
-  STACK_OF(X509_INFO) *sk=NULL;
-  STACK_OF(X509) *stack=NULL, *ret=NULL;
-  BIO *in=NULL;
-  X509_INFO *xi;
-  int first = 1;
-
-  if (!(stack = sk_X509_new_null())) {
-    printf("memory allocation failure\n");
-    goto end;
-  }
-
-  if (!(in=BIO_new_file(certfile, "r"))) {
-    printf("error opening the file, %s\n",certfile);
-    goto end;
-  }
-
-  /* This loads from a file, a stack of x509/crl/pkey sets */
-  if (!(sk=(STACK_OF(X509_INFO) *)PEM_X509_INFO_read_bio(in,NULL,NULL,NULL))) {
-    /*     if (!(sk=PEM_X509_read_bio(in,NULL,NULL,NULL))) { */
-    printf("error reading the file, %s\n",certfile);
-    goto end;
-  }
-
-  /* scan over it and pull out the certs */
-  while (sk_X509_INFO_num(sk)) {
-    /* skip first cert */
-    if (first) {
-      xi=sk_X509_INFO_shift(sk);
-      X509_INFO_free(xi);
-      first = 0;
-      continue;
-    }
-    xi=sk_X509_INFO_shift(sk);
-    if (xi->x509 != NULL) {
-      sk_X509_push(stack,xi->x509);
-      xi->x509=NULL;
-    }
-    X509_INFO_free(xi);
-  }
-  if (!sk_X509_num(stack)) {
-    printf("no certificates in file, %s\n",certfile);
-    sk_X509_free(stack);
-    goto end;
-  }
-  ret=stack;
-end:
-  BIO_free(in);
-  sk_X509_INFO_free(sk);
-  return(ret);
-}
-
-void create_params(X509 *cert, STACK_OF(X509) *cas,
-		   extra_mapping_params ***ret_params)
-{
-	int len = 0, i, size = 0;
-	unsigned char *p, *buf = NULL;
-	extra_mapping_params **params = NULL;
-	X509 *x;
-
-	if (cas)
-		size = sk_X509_num(cas);
-	params = malloc((size+2)*sizeof(extra_mapping_params *));
-	params[size+1] = NULL;
-
-	/* 1st element is user's certificate */
-	len = i2d_X509(cert, NULL);
-	p = buf = malloc(len);
-	i2d_X509(cert, &p);
-	params[0] = malloc(sizeof(extra_mapping_params));
-	params[0]->content_type = X509_CERT;
-	params[0]->content = buf;
-	params[0]->content_len = len;
-
-	/* add other certificates to the array */
-	for (i = 0; i < size; i++) {
-		x = sk_X509_value(cas, i);
-		params[i+1] = malloc(sizeof(extra_mapping_params));
-		len = i2d_X509(x, NULL);
-		p = buf = malloc(len);
-		i2d_X509(x, &p);
-		params[i+1]->content_type = X509_CERT;
-		params[i+1]->content = buf;
-		params[i+1]->content_len = len;
-	}
-	*ret_params = params;
-}
-
-int main(void)
-{
-	int uid, gid, ret, i;
-	extra_mapping_params **params = NULL;
-	BIO *tmp = NULL;
-	X509 *cert = NULL, *x;
-	STACK_OF(X509) *cas = NULL;
-	unsigned char *proxy_file;
-
-	if (gums_init())
-		return -1;
-	proxy_file = getenv("X509_USER_PROXY");
-	if (proxy_file == NULL) {
-		fprintf(stderr, "X509_USER_PROXY is not set\n");
-		return -1;
-	}
-	tmp = BIO_new(BIO_s_file());
-	BIO_read_filename(tmp, proxy_file);
-	cert = (X509 *) PEM_read_bio_X509(tmp, NULL, NULL, NULL);
-	cas = load_chain(proxy_file);
-	create_params(cert, cas, &params);
-	ret = gums_gss_princ_to_ids("spkm3", NULL, &uid, &gid, params);
-	fprintf(stderr, "gums_gss_princ_to_ids returns %d uid=%d gid=%d\n",
-		ret, uid, gid);
-
-	if (tmp)
-		BIO_free(tmp);
-	if (cert)
-		X509_free(cert);
-	if (cas)
-		sk_X509_pop_free(cas, X509_free);
-
-	free_plugin_config_params();
-
-	if (params) {
-		for (i=0; params[i] != NULL; i++) {
-			free(params[i]->content);
-			free(params[i]);
-		}
-		free(params);
-	}
-
-	return 0;
-}
-#endif
-- 
2.56.1

