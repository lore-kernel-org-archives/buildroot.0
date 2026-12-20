Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F31606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 21:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XaJRDTqy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=gS9O7cN5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C523D6060D;
	Sun, 20 Dec 2026 21:30:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JbGpDRIeMtcW; Sun, 20 Dec 2026 21:30:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE7FE60615
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797802216;
	b=KxRE51oRqo97gutAmwbR1X9HYDjS9fD0Sxqbt1jiq+crnculPB/JgZiHakDkeBq2FXbh
	 iE9nG7eheSRPQoPRb1BDZDPlhxYgGVeo9wr78090pAv+ebCa9O5At4PG37DEQ5khctfj4
	 +USqp9ELQMAGKzOqsAZKy6FItxpBBlHqjEJ1vUiPHLSLHxDp6W51wDSEBOdvT3GJKkU77
	 VKX5i3/mHHMuaOomvq8MJr1llqNBwDKgd/GryDWZYaSp2QRFmQbzNKI0koyifAqjF8t90
	 /py2ENea64BR4bP38ba53FbRrA7WO2btb793mcygKchArCLEjfnsh0aqFA0WzAay6yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797802216;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HgEJRBH6IHRCCaLJFD6QPvtRVtpdf5yJNyCK95Wi074=;
	b=Dopw+APgXwxUy/yIvioQ9rTb9YU7XkAEpX00h4J+Gr/wC5MEkee4w38On1CX/EJS08sK
	 iP8NJav/HTpILoItr6J9ONpFscLEIEzlVjJIkxc6RzjgpVdG66QEn1p9PGawqw9asHmRM
	 osItShMbZJQKqRlkBZpeUr6N0Kq6PQnKk3KSbu9Fd7incRiDCoj6VRj81lGyaLHMPctdL
	 TugxxaaApFnPEjqSt9pJ6z1aiHm3rxpVPJlzbnjQw+QB+8co5fRO43DNAj5slHpbsSI1W
	 ocwL0uT2DJWtMcfGF5NBQOzMG834M9SOCZA1VOsaEDsdhtwTWpRAth6UQeXySOk8otg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797802216;
	bh=HgEJRBH6IHRCCaLJFD6QPvtRVtpdf5yJNyCK95Wi074=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=XaJRDTqym0+6NW1dJK5yd3WWIy3JzNm4KLSXH5SAx1zE8oPA4cWNdJaWzzyReV+6B
	 z5aGmzzgRHPr/ZCE+2ppNHJ3Am48xUl0Uoxxz91LEw6vRFLIQAYuNLq66+CKSb92/n
	 Ji4NPJ9nyTXHdnx+c8+jUp11MO5DwDBDFc7uXLdV4rfVfFrG0IunF2AMkFeH7WwJbk
	 AbgO8bjx3s6jAzTOUDj2PbvXil3lIDDxMsDvLNV1Qc3Ns1nkUnBE5hfCoWN0FpVI8P
	 qI2jts1BbYyA9l85WjEXhE8L8TA6/eiBF9aiucdsA1z/F9X5PK6k6Zmg05777nmmru
	 dDvKI/k4yaoxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE7FE60615;
	Sun, 20 Dec 2026 21:30:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EAC919DF
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E834A4062A
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LJe9qJaZ5vn1 for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 21:30:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C0B3940626
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=gS9O7cN5
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C0B3940626
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 21:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797802142;
 bh=KGVYIpxKj0numo5LQQs3UYVck2BegMTmbgygVQLDf6I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=gS9O7cN5a3+MvQXWihz/9hJYkKwbgmXbo43kOx8sHwczLVBM9z4RqnJWMoF6YXXUX
 gwacpTwUi3/wIbH1JhpWhjTDhE9IntY5eejbT7pEpNbUHdas2ICNmTHtJO37JOKusK
 VF4JsxQ/HJd1YyyPsPtpjJZ4xdhqOgGzy1vJxHvx7Bj9t8Tj67pbgMhSWtGqzoF8VD
 8QuCGqNtaAtU8ndWPZyH7I4l7b4dOp6pUxkL/ynR2WqrN5AYc7YPYhDCQYiOL1UWZn
 P6YiKkOugruB6Azz2UrKRM3lylRzB1sxd/wZuxllxpp0eolJKHVgz1skHa6pjdhaeA
 GuEv5RnG90CrA==
X-KAS-Sym: v3:f51bdf72230551df:JQrdjjUeJvuhN9+2os1FFO/bg2jsQAN9xsCByLqSHKCk0
 yPExPSFs37w2mhBXRMVQSDGxi0wtZAHyZiWElfn9ed7dzXFwYFFdbWQ+OH/SQen94EcY9g4vI/8
 gMry1zcCh+a0raVLVoPXITdebw6kSdse/8xddyILJCLseeV254K1CHgdj0024av2ozLdPMTXNZP
 OWmZcTtW8VhiCm6tZLJStzd2ywLowmmgqKoHdHhWOajOzIiL/y/MiKslal/WM0zAFQKGE0M112Z
 GqeCAPqbOaKyuOlmM0AeXz1vvBFlQ59MDkT4mxuSNfEg0r9azjNBgEKiMCcuoW0VUSsmNTmQ==:
 4R6Ia10YQGRyHDHpf05K+StwW6Cgfs7YeZtEhj3X3CtwKOBcXb9Mvn9xN33kHLhRjmfb1Qe5XjP
 +Z2rSV6OnEnLsp4GL+r0xq4nkrNYXNbKPemBHiZbqsUPYuVrEqLogcFLyRFMfg8Z9trteLAA0g2
 4fuXWHfwm+XvNTOEDr/bWMJVsFe8N2tI9nzqmDn4qKw0jmS2iZUPxuUNf5QRulViNvVBus4U9fj
 XvB8f7Ka6RgvFp7Yb0z5wMHQ8PlMhEbNVW/CKIeK0uH660Qzik+YK/ODH0yHpef67p61jQ45w+3
 nn5G8fdTRH5Xz0oS807kKj6uQdxjBKpFL7aEbRPBvR9G3730UuMdAfO5/8gse8puQOxACGjmQeK
 ZlU3iKDSLbjQagAXYOO+J1Y8xd3Vv9qXxNqZLrLnxk9yKc26hBLxW41GcFhNjXCX/SesP6tHHTK
 QSA9HEhSf8Qkp5GgLmo3EB+TLqGbLy9ZdDo8SyTqPFHvmG0gaahhJOg4NBxYVA6gbnHlP4ofFm8
 981VHeFD3zVTwoNAmZH61qgOGa7ZaN2kciGEBVP+8VUtw7NvJNuKIuQI7F7C1/PScAmRlKuriGd
 t1kzaPllv257xjsHcg+FtCRpnuVthUY1UGfNBDUSilvp7x1OG5SLVn3HT6bMQI37hdmRDirX8aS
 sav1izshFdI7C+C0E6v8bKnzDmElfS03WI8ZU4pm1M1SNqPHxaech15LcUFYxW0YB
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 03D21A4C2EE2;
 Sun, 20 Dec 2026 22:29:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:51724)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfOSg-000000006Fb-3Ozt;
 Sun, 20 Dec 2026 22:28:58 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 22:28:54 +0100
Message-ID: <20261220212856.356252-11-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220212856.356252-1-bernd@kuhls.net>
References: <20261220212856.356252-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -----
Subject: [Buildroot] [PATCH 11/12] package/php-yaml: fix build with php 8.6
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
 .../0001-PHP8.6.0-beta2-compatible-109.patch  |  51 ++++++
 ...se-memory-leaks-and-outstanding-TODO.patch | 147 ++++++++++++++++++
 2 files changed, 198 insertions(+)
 create mode 100644 package/php-yaml/0001-PHP8.6.0-beta2-compatible-109.patch
 create mode 100644 package/php-yaml/0002-Fix-some-edge-case-memory-leaks-and-outstanding-TODO.patch

diff --git a/package/php-yaml/0001-PHP8.6.0-beta2-compatible-109.patch b/package/php-yaml/0001-PHP8.6.0-beta2-compatible-109.patch
new file mode 100644
index 0000000000..03903beef8
--- /dev/null
+++ b/package/php-yaml/0001-PHP8.6.0-beta2-compatible-109.patch
@@ -0,0 +1,51 @@
+From a7a3b8680b8fbf0895fd63371a0ffc1305b1a5b8 Mon Sep 17 00:00:00 2001
+From: Sunch <120295462+Sunch233@users.noreply.github.com>
+Date: Tue, 15 Sep 2026 21:17:40 +0800
+Subject: [PATCH] PHP8.6.0 beta2 compatible (#109)
+
+* Fix build on PHP8.6.0 beta2
+
+The zval_dtor() alias of zval_ptr_dtor_nogc() has been removed.
+
+* update CI
+
+* fix
+
+Upstream: https://github.com/php/pecl-file_formats-yaml/commit/a7a3b8680b8fbf0895fd63371a0ffc1305b1a5b8
+
+[Bernd: backported to 2.3.0]
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ .github/workflows/main.yml     | 2 ++
+ parse.c                        | 2 +-
+ tests/yaml_parse_file_002.phpt | 2 +-
+ 3 files changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/parse.c b/parse.c
+index 1b08134..b0f836a 100644
+--- a/parse.c
++++ b/parse.c
+@@ -924,7 +924,7 @@ eval_timestamp(zval **zpp, const char *ts, size_t ts_len)
+ 		}
+ 
+ 	} else {
+-		zval_dtor(*zpp);
++		zval_ptr_dtor_nogc(*zpp);
+ 		ZVAL_STRINGL(*zpp, ts, ts_len);
+ 		return SUCCESS;
+ 	}
+diff --git a/tests/yaml_parse_file_002.phpt b/tests/yaml_parse_file_002.phpt
+index 2e8d795..94c6c5e 100644
+--- a/tests/yaml_parse_file_002.phpt
++++ b/tests/yaml_parse_file_002.phpt
+@@ -36,6 +36,6 @@ Warning: yaml_parse_file(): %r(Filename|Path)%r %r(cannot|must not)%r be empty i
+ 
+ Warning: yaml_parse_file(): %r(Filename|Path)%r %r(cannot|must not)%r be empty in %s on line %d
+ 
+-Warning: yaml_parse_file(invalid): %r[Ff]%railed to open stream: No such file or directory in %s on line %d
++Warning: yaml_parse_file(%r(?:invalid)?%r): %r[Ff]%railed to open stream: No such file or directory in %s on line %d
+ 
+ Warning: yaml_parse_file() expects at least 1 %r(argument|parameter)%r, 0 given in %s on line %d
+-- 
+2.53.0
+
diff --git a/package/php-yaml/0002-Fix-some-edge-case-memory-leaks-and-outstanding-TODO.patch b/package/php-yaml/0002-Fix-some-edge-case-memory-leaks-and-outstanding-TODO.patch
new file mode 100644
index 0000000000..7cdf82ebc9
--- /dev/null
+++ b/package/php-yaml/0002-Fix-some-edge-case-memory-leaks-and-outstanding-TODO.patch
@@ -0,0 +1,147 @@
+From 0b61dfbd865748132d62976ef3a600077ef50500 Mon Sep 17 00:00:00 2001
+From: Rasmus Lerdorf <rasmus@php.net>
+Date: Sun, 5 Apr 2026 15:08:31 +0100
+Subject: [PATCH] Fix some edge-case memory leaks and outstanding TODOs (#103)
+
+* Fix some edge-case memory leaks and outstanding TODOs
+
+* get rid of the goto
+
+* Fix Windows CI and init retval
+
+Upstream: https://github.com/php/pecl-file_formats-yaml/commit/0b61dfbd865748132d62976ef3a600077ef50500
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ .github/workflows/main.yml |  2 +-
+ emit.c                     | 11 ++++++++---
+ parse.c                    | 15 +++++++++------
+ yaml.c                     |  2 +-
+ 4 files changed, 19 insertions(+), 11 deletions(-)
+
+diff --git a/emit.c b/emit.c
+index ab7e46c..69b7f30 100644
+--- a/emit.c
++++ b/emit.c
+@@ -580,15 +580,14 @@ static int y_write_array(
+ 			/* emit key */
+ 			status = y_write_zval(state, &key_zval, NULL);
+ 			if (SUCCESS != status) {
+-				return FAILURE;
++				break;
+ 			}
+ 		}
+ 
+ 		status = y_write_zval(state, elm, NULL);
+ 
+-
+ 		if (SUCCESS != status) {
+-			return FAILURE;
++			break;
+ 		}
+ 	} ZEND_HASH_FOREACH_END();
+ 
+@@ -602,6 +601,10 @@ static int y_write_array(
+ 	}
+ #endif
+ 
++	if (FAILURE == status) {
++		return FAILURE;
++	}
++
+ 	if (Y_ARRAY_SEQUENCE == array_type) {
+ 		status = yaml_sequence_end_event_initialize(&event);
+ 	} else {
+@@ -747,6 +750,7 @@ y_write_object_callback (
+ 				" to contain a key named 'tag' with a string value",
+ 				clazz_name);
+ 		zend_string_release(str_key);
++		zval_ptr_dtor(&zret);
+ 		return FAILURE;
+ 	}
+ 	zend_string_release(str_key);
+@@ -758,6 +762,7 @@ y_write_object_callback (
+ 				" to contain a key named 'data'",
+ 				clazz_name);
+ 		zend_string_release(str_key);
++		zval_ptr_dtor(&zret);
+ 		return FAILURE;
+ 	}
+ 	zend_string_release(str_key);
+diff --git a/parse.c b/parse.c
+index 17f70ba..c504cb3 100644
+--- a/parse.c
++++ b/parse.c
+@@ -149,8 +149,7 @@ void php_yaml_read_all(parser_state_t *state, zend_long *ndocs, zval *retval)
+ 	}
+ 
+ 	if (Y_PARSER_FAILURE == code) {
+-		//TODO sdubois
+-		//zval_ptr_dtor(&retval);
++		zval_ptr_dtor(retval);
+ 		ZVAL_UNDEF(retval);
+ 	}
+ }
+@@ -165,6 +164,8 @@ void php_yaml_read_partial(
+ {
+ 	int code = Y_PARSER_CONTINUE;
+ 
++	ZVAL_UNDEF(retval);
++
+ 	while (Y_PARSER_CONTINUE == code) {
+ 
+ 		if (!NEXT_EVENT()) {
+@@ -201,8 +202,8 @@ void php_yaml_read_partial(
+ 	}
+ 
+ 	if (Y_PARSER_FAILURE == code) {
+-		//TODO sdubois
+ 		if (Z_TYPE_P(retval) != IS_UNDEF) {
++			zval_ptr_dtor(retval);
+ 			ZVAL_UNDEF(retval);
+ 		}
+ 	}
+@@ -401,6 +402,8 @@ void handle_mapping(parser_state_t *state, zval *retval)
+ 		get_next_element(state, &value);
+ 
+ 		if (Z_TYPE(value) == IS_UNDEF) {
++			zval_ptr_dtor(retval);
++			ZVAL_UNDEF(retval);
+ 			yaml_event_delete(&src_event);
+ 			yaml_event_delete(&key_event);
+ 			zval_ptr_dtor(&key);
+@@ -477,15 +480,15 @@ void handle_mapping(parser_state_t *state, zval *retval)
+ 	}
+ 
+ 	if (YAML_MAPPING_END_EVENT != state->event.type) {
+-		//TODO Sean-Der
++		zval_ptr_dtor(retval);
+ 		ZVAL_UNDEF(retval);
+ 	}
+ 
+-	if (NULL != retval && NULL != state->callbacks) {
++	if (Z_TYPE_P(retval) != IS_UNDEF && NULL != state->callbacks) {
+ 		/* apply callbacks to the collected node */
+ 		if (Y_FILTER_FAILURE == apply_filter(
+ 				retval, src_event, state->callbacks)) {
+-			//TODO Sean-Der
++			zval_ptr_dtor(retval);
+ 			ZVAL_UNDEF(retval);
+ 		}
+ 	}
+diff --git a/yaml.c b/yaml.c
+index a91d4f1..7fb0a02 100644
+--- a/yaml.c
++++ b/yaml.c
+@@ -528,7 +528,7 @@ PHP_FUNCTION(yaml_parse_url)
+ 
+ 	if (zndocs != NULL) {
+ 		/* copy document count to var user sent in */
+-		zval_dtor(zndocs);
++		zval_ptr_dtor(zndocs);
+ 		ZVAL_LONG(zndocs, ndocs);
+ 	}
+ 
+-- 
+2.53.0
+
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
