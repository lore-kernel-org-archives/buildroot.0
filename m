Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC551606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K9QzAvkA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=IjKZavYC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9942D6060D;
	Sun, 20 Dec 2026 21:30:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BxNTlLCN4z9g; Sun, 20 Dec 2026 21:30:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 901BD60615
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802204;
	b=bHmNujqJ+nTG9aaGGyb+tifRe7v/ZsHfPY0eGG1UbkQE4/RjEHS1BIHfaXsgduQWeZvP
	 1+7zqY13NjDnhO+FI3QcYt4I/fpaOQ9cQAQd2NK4Yqh+M9LyPbRpz10lb10np5nYRRo70
	 HBvdi2P5w8PpXtaKJUg0mP+bTLBsil83UdPLORJNenIjdJdd4hv7a0ZsJ2uILGxvpGv48
	 jZvEnRv/R8GFNzIKnN7NshnaKCrM72HbNDWSP2ZSVrO11+/iDAE+JWxhL6CHbRI69mc4O
	 OJK4KxS2X2UzJGRes5xJrwDiNUJiK/6jpWy9S3pVmnP09RXJPGBbIboTZoWGwYurHLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802204;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FZe9qZTlG8syAXJdIa5YHFK+wdrOfGV2WpPxEchg0+U=;
	b=hQtj2/aW8mm8USv/ixoLD0eCAp6BLXqU2U1OVZrOQ7kVNYEljzMk93dgli+NCMSL5Ry/
	 MfSS9gv76z+xXqkYJ4xiNZ/opKJ60dE++Lj8dV2AwL9cbWpGGifEmpCBofA2TrC6vDUj6
	 KKOxfdTvkQ2YSo+mOHtS7rBGa48KZFHjrQRADyLfUYq+ALFCNyfTBG2P3pzHFkvD7p5oH
	 N/bEbBH3Mm45BbIShYNLxBnKmnmUDQZZ3NKoRA7uvZ7H9TVH4scxcHzOWQp+C4F7zcF0w
	 xf5v8s1qJTPHCtFdpsnuXN1xZDN0qbipz1eQqW3CQDj/utAk4EZ/TDEczohIWW8NCGQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802204;
	bh=FZe9qZTlG8syAXJdIa5YHFK+wdrOfGV2WpPxEchg0+U=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=K9QzAvkAGLgwbnBAG6WLVnf8SeV4YZMg5J+AOchS08OOda+IzJ12/Qc9mkJxdsW9R
	 YhwElUNGU5qHgLX9MhnrgJDoU4BN04MGLiBfecLvT80jZq/0Eo3su89x64GU437Etc
	 TVqCTFWMYzucronUgNTzp4XvIEThPqwE6QXMaremBI5Pyku/pNTsqgJVZLEoSGohxm
	 qzwtmJPJrHYmfZmf7oHHDhLbyDa04H4UZrGGvGob3k2gTKL+/UriFkoOLLa0tARk0K
	 tcj1po0JX11ZG7O37Ob5Y6TRO05rXXzwvjPI00jCl0ZhCT7Y/eg6FvDIB25y9Kgp+u
	 iQG6fpzmpYQSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 901BD60615;
	Sun, 20 Dec 2026 21:30:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2ABE7EC9
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1B6F5400A1
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iKwCFcurdzVW for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:30:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0C15D40076
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=IjKZavYC
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0C15D40076
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802138;
 bh=ScyRqiVJIweJZG52/UIfHzW4e4beNzOPwnSxHukbbhw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=IjKZavYCidM4VhBCswNcsCB3R3WYPkujnOh4oQOtWPMh21Marspe0jg/53DMWQYGJ
 47HKVkKsD3v24O0LYZXwYw3zD243Ii5R8pTH3K6m72Dv236n9VAsIlx1LHMouKViCq
 QWLgRkI4vSaV6zPNRdfzkVnMnbfbYbtNm1X6TXJRd9+So05qKMZtxfsPSOynfmhR1P
 IFrfygs6UIEDbdhdj0c6UODgN9138Sa+09A5DdvClUZBR08wVL61TUUwpM9ZOBPUiX
 9Y5hAppvloiWOho96VrGxtFl76pcpbo1NWmOKtpo0jgwiemcq2+Qo3IaufcQJ/kz4X
 FAtjewk2ivuvg==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 HuZ7uDVJkV+LdC6Am82f9gMpUlA3/SZleRoJifntlz7y3HRWXXpbH5DEoLN4cyW3hrucpAg2wbk
 AYWWB/BDbIhQS5C6XeIQJHbLv0xRTigUIBCE1xApt7DfhmrGUj1JGoN4ofwExmCsDWZjDfLD8MO
 12ss9DXfbO+/hd9n2KeaDCyzF5UFHW53ktDuu4bFUMtoFl8xAjuVnGNnu/U41is/fkqj3hcTSrA
 XjYjV7Z0o8+IOrO4VA7h2JLPGNZFVHQSAouMrdYfWpvtb6T0q/WdpTdtHkhSO8SOoc/STyyZ/XG
 O17eF/AYoh9yAvDaPTMTlpGEIB/1/2FEVi8qSRjHkutAnMfcCJ6n62m9JJz3uaUz4CqG8HKZqG1
 Gev6Ft8RVMrO8Bnt0H0cSHOaLvj1jupUQ7vwSrHG03u/0PfRVLXnNehvKGLIrv7QsNMEh0ew7gG
 zuANTJMGL3ssWutzMNk+PeNqWUOEszEysdBbY99DjEqCSKdK/1jX5xwf0hUbmr3q2RQ3qvXpXGu
 YYEHWmE2Kx8/39del7l4AjV1BKAb+lJmu/nV1QIyQOVEiuto+WyWfVBSPF8Sx+18tEvzwE0cGqX
 o2LJbU8cYfsgYF+XJBvLMn8wrOZdGpEEPKCTB0TDRH+vTi/f9H8JkQyseDImWu0WVej6t3unp+s
 woPPzxuqdygZBFt1oSTppgPvlsTpTqOvHYDKu5B2NUuIfnN4WN9ZhBXmkJrCYzVI=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 7D96CA4C2ECB;
 Sun, 20 Dec 2026 22:28:58 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSg-000000006Fb-1cE8;
 Sun, 20 Dec 2026 22:28:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:49 +0100
Message-ID: <20261220212856.356252-6-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -----
Subject: [Buildroot] [PATCH 06/12] package/php-memcached: fix build with php
 8.6
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 =?UTF-8?q?Herv=C3=A9=20Codina?= <herve.codina@bootlin.com>,
 Nicolas Carrier <carrier.nicolas0@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 .../0001-fix-build-on-PHP-8.6-580.patch       | 141 ++++++++++++++++++
 1 file changed, 141 insertions(+)
 create mode 100644 package/php-memcached/0001-fix-build-on-PHP-8.6-580.patch

diff --git a/package/php-memcached/0001-fix-build-on-PHP-8.6-580.patch b/package/php-memcached/0001-fix-build-on-PHP-8.6-580.patch
new file mode 100644
index 0000000000..6dec67a9df
--- /dev/null
+++ b/package/php-memcached/0001-fix-build-on-PHP-8.6-580.patch
@@ -0,0 +1,141 @@
+From 3c73b4f0abe5bbfbbbe686f44a8ae52fcd3e67ee Mon Sep 17 00:00:00 2001
+From: pavetheway91 <pave@freebsd.org>
+Date: Tue, 2 Jun 2026 00:27:27 +0300
+Subject: [PATCH] fix build on PHP 8.6+ (#580)
+
+* fix session on PHP 8.6+
+reference:
+https://github.com/php/php-src/commit/71096cd87382c3df399a349a1ffd36f112b37aea
+
+* fix offsetof on PHP 8.6+
+reference:
+https://github.com/php/php-src/commit/7114314c5a96c362b95663f7e7c9184586721f58
+
+* Fix zval_dtor on PHP 8.6+
+reference:
+https://github.com/php/php-src/commit/df8ce6ddbd713d7e9163dd60d19648e2e4a8bb80
+
+Upstream: https://github.com/php-memcached-dev/php-memcached/commit/3c73b4f0abe5bbfbbbe686f44a8ae52fcd3e67ee
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ php_memcached.c         | 16 ++++++++--------
+ php_memcached_session.c | 12 +++++++++---
+ 2 files changed, 17 insertions(+), 11 deletions(-)
+
+diff --git a/php_memcached.c b/php_memcached.c
+index b78eb82..47ed2d3 100644
+--- a/php_memcached.c
++++ b/php_memcached.c
+@@ -195,7 +195,7 @@ typedef struct {
+ } php_memc_result_callback_ctx_t;
+ 
+ static inline php_memc_object_t *php_memc_fetch_object(zend_object *obj) {
+-	return (php_memc_object_t *)((char *)obj - XtOffsetOf(php_memc_object_t, zo));
++	return (php_memc_object_t *)((char *)obj - offsetof(php_memc_object_t, zo));
+ }
+ #define Z_MEMC_OBJ_P(zv) php_memc_fetch_object(Z_OBJ_P(zv));
+ 
+@@ -280,7 +280,7 @@ typedef struct {
+ } php_memc_server_t;
+ 
+ static inline php_memc_server_t *php_memc_server_fetch_object(zend_object *obj) {
+-	return (php_memc_server_t *)((char *)obj - XtOffsetOf(php_memc_server_t, zo));
++	return (php_memc_server_t *)((char *)obj - offsetof(php_memc_server_t, zo));
+ }
+ #define Z_MEMC_SERVER_P(zv) php_memc_server_fetch_object(Z_OBJ_P(zv))
+ 
+@@ -1689,7 +1689,7 @@ static void php_memc_getMulti_impl(INTERNAL_FUNCTION_PARAMETERS, zend_bool by_ke
+ 	}
+ 
+ 	if (!retval || EG(exception)) {
+-		zval_dtor(return_value);
++		zval_ptr_dtor_nogc(return_value);
+ 		RETURN_FROM_GET;
+ 	}
+ }
+@@ -1892,7 +1892,7 @@ PHP_METHOD(Memcached, fetchAll)
+ 	status = php_memc_result_apply(intern, s_fetch_all_apply, 0, return_value);
+ 
+ 	if (s_memc_status_handle_result_code(intern, status) == FAILURE) {
+-		zval_dtor(return_value);
++		zval_ptr_dtor_nogc(return_value);
+ 		RETURN_FALSE;
+ 	}
+ }
+@@ -2935,7 +2935,7 @@ PHP_METHOD(Memcached, getVersion)
+ 	array_init(return_value);
+ 	status = memcached_server_cursor(intern->memc, callbacks, return_value, 1);
+ 	if (s_memc_status_handle_result_code(intern, status) == FAILURE) {
+-		zval_dtor(return_value);
++		zval_ptr_dtor_nogc(return_value);
+ 		RETURN_FALSE;
+ 	}
+ }
+@@ -2977,7 +2977,7 @@ PHP_METHOD(Memcached, getAllKeys)
+ 	 */
+ 	if (rc != MEMCACHED_CLIENT_ERROR && rc != MEMCACHED_SERVER_ERROR
+ 	    && s_memc_status_handle_result_code(intern, rc) == FAILURE) {
+-		zval_dtor(return_value);
++		zval_ptr_dtor_nogc(return_value);
+ 		RETURN_FALSE;
+ 	}
+ }
+@@ -4404,7 +4404,7 @@ PHP_MINIT_FUNCTION(memcached)
+ 	zend_class_entry ce;
+ 
+ 	memcpy(&memcached_object_handlers, zend_get_std_object_handlers(), sizeof(zend_object_handlers));
+-	memcached_object_handlers.offset    = XtOffsetOf(php_memc_object_t, zo);
++	memcached_object_handlers.offset    = offsetof(php_memc_object_t, zo);
+ 	memcached_object_handlers.clone_obj = NULL;
+ 	memcached_object_handlers.free_obj  = php_memc_object_free_storage;
+ 
+@@ -4415,7 +4415,7 @@ PHP_MINIT_FUNCTION(memcached)
+ 
+ #ifdef HAVE_MEMCACHED_PROTOCOL
+ 	memcpy(&memcached_server_object_handlers, zend_get_std_object_handlers(), sizeof(zend_object_handlers));
+-	memcached_server_object_handlers.offset = XtOffsetOf(php_memc_server_t, zo);
++	memcached_server_object_handlers.offset = offsetof(php_memc_server_t, zo);
+ 	memcached_server_object_handlers.clone_obj = NULL;
+ 	memcached_server_object_handlers.free_obj = php_memc_server_free_storage;
+ 
+diff --git a/php_memcached_session.c b/php_memcached_session.c
+index e509cb8..7ac5344 100644
+--- a/php_memcached_session.c
++++ b/php_memcached_session.c
+@@ -324,15 +324,21 @@ PS_OPEN_FUNC(memcached)
+ 
+ 	memcached_server_list_st servers;
+ 
++#if PHP_VERSION_ID >= 80600
++    const char *save_path_str = ZSTR_VAL(save_path);
++#else
++    const char *save_path_str = save_path;
++#endif
++
+ 	// Fail on incompatible PERSISTENT identifier (removed in php-memcached 3.0)
+-	if (strstr(save_path, "PERSISTENT=")) {
++	if (strstr(save_path_str, "PERSISTENT=")) {
+ 		php_error_docref(NULL, E_WARNING, "failed to parse session.save_path: PERSISTENT is replaced by memcached.sess_persistent = On");
+ 		PS_SET_MOD_DATA(NULL);
+ 		return FAILURE;
+ 	}
+ 
+ 	// First parse servers
+-	servers = memcached_servers_parse(save_path);
++	servers = memcached_servers_parse(save_path_str);
+ 
+ 	if (!servers) {
+ 		php_error_docref(NULL, E_WARNING, "failed to parse session.save_path");
+@@ -343,7 +349,7 @@ PS_OPEN_FUNC(memcached)
+ 	if (MEMC_SESS_INI(persistent_enabled)) {
+ 		zend_resource *le_p;
+ 
+-		plist_key_len = spprintf(&plist_key, 0, "memc-session:%s", save_path);
++		plist_key_len = spprintf(&plist_key, 0, "memc-session:%s", save_path_str);
+ 
+ 		if ((le_p = zend_hash_str_find_ptr(&EG(persistent_list), plist_key, plist_key_len)) != NULL) {
+ 			if (le_p->type == s_memc_sess_list_entry()) {
+-- 
+2.53.0
+
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
