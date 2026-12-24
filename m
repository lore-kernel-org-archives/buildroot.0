Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEA9606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i1m/RU+i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o3o6huQL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76F7C60BA4;
	Thu, 24 Dec 2026 00:03:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NwRqGqtDvz-E; Thu, 24 Dec 2026 00:03:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F18D460AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070623;
	b=qT7/FbNm3O/SibE9Aw8PfUYAj20Q5ZaZExAzjbYsHdhGRGaFGMz+3J3MeL1cH2zAzEsT
	 BURBcXBWAWRYW5NjxdA2khGJFzhu2hAaDCal5D50kxPOqxYAnr3HvN5h6fjh7UvUIq1QU
	 0UcNsJ6cvcE+yU107/lR97sYYUeTjFNe0fuGsz/JZFOxmzrnrHOTTaM+g6BfrWZT5xIPx
	 FqewgaP2Qs+4IpmYLR1odKgn3bWBIUSVJ5bzmbrz9rjp33WlWYX/Xph7XQA5YXqhkVQ5m
	 Q2srxq8nwTvXDQGgu32AJNv6KVr3tSAdo4im9alqThdUix3QgQjCiMp/X5kLuYqoYmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070623;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=39fF7fZucfbjI0VnQabVM6skmCo+opqjHZqBfHH3fQU=;
	b=jy/phh+Tl13VHEUTnyX0MXvz3KyT8Z0X4r3wrC3pIb5fv0+TlANogBTbvHZjWSNsQO3B
	 1vtnSOD1air9cFvFOTwdtbJps6jhiwUPz2GUE80KKipePovkjV4YRzGjGxfdtUHt3K+JI
	 kBrS26CIywAYHrKcMEdYX/EIqWPkRmkugtY/0TdMfNDZE/xeSwP6gUMJr8PqNHdJ5Ns2i
	 JNZdTYua8CKfMVBWlz7XLaBP8jbq8QYX3tkxCDhTABcjvUJutpX8a/RkeQSnUjAKvWyty
	 7sMg0qAp7MDHgBNju18jmfAdBELIn0FZuSxKlK2QyOjLoauv+/lgSzyxCwqFRqnJ/5w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070623;
	bh=39fF7fZucfbjI0VnQabVM6skmCo+opqjHZqBfHH3fQU=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=i1m/RU+iGqL6esMsSNguzkd8zs500J/AIq40M16Ah6jSHJObZXW9NhOT5XcyS6ItK
	 J/w2OpFJUSRK9CEa3NWrvbwoc8Z7DcPzDexswxDLf0v0LyuIjh5Hp0A4vYkmYtsWzf
	 5nHdf+a+2x+TV2Cj9D9DdI1rgwUz6SvY6frqep+nUyqAaFddgmBhUFP4LXmdwqpExu
	 XKGgVlnQryAImGbnw/McMhPJIMifav9+fIJJglte+JsM5+pYYn2aO1xyOau/wDr4ML
	 VkIPXOZJ1Hy1cCwgS9eS4SDpTR41Ch8NPUJUt/oeRK5kOWHxsN9fOB7wW7ChJstsIW
	 XJiS7fNEJhZGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F18D460AB0;
	Thu, 24 Dec 2026 00:03:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 13FCB1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 11452400FF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9EbaKxKmf5VZ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:03:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5B7B94008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::529"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::529; helo=mail-pg1-x529.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=o3o6huQL
Received: from mail-pg1-x529.google.com (mail-pg1-x529.google.com
 [IPv6:2607:f8b0:4864:20::529])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5B7B94008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:03:40 +0000 (UTC)
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-ce3ef8368d2so1452956a12.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798070620; x=1798675420; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q+H6DxzcU1CdbBf0+8c9yKrGn2V9gRV+9TyZUPBV+xI=;
 b=o3o6huQLngw5PsIat3gqcLqsF0tjmKcWzTm9Jf+rJMD7QZY0tZbr4C7UQSQ4MVXWS/
 Iq/0catP2STpb76WeRLG+pt/T/gZzzW1GflTDyjSQTnjkc3hCu2H+VSO1NgH5ZU3YGqy
 XqOw3eVSN6mp0YJpm8do8kzBCrCzzl7jxBaPyiDyoeUgFQZV36c+HQHeChxCeN1C41si
 NN8/x33Om19Ca9oYSyPUOznyHZXGGXXBJMC651HB+IfsnpfmQVhdGUFXbJ/vJoFtXwtr
 UR5DWbr5cm30kG/EgfbLPczGMzzr0yzvF6OZ/pMu8Xztv1Pztyw1OQ/wLFzwi6FrloZ0
 TQsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798070620; x=1798675420;
 h=content-disposition:content-type:mime-version:message-id:subject:to
 :from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q+H6DxzcU1CdbBf0+8c9yKrGn2V9gRV+9TyZUPBV+xI=;
 b=q1Ouj25CaNovhPPedImDPo3lAf02uOv9dsG3Za6fP4ZjDLfd24sPAo/X+OL/1pHJLu
 AIHHbxjsEgnGViKzJVlfh+PY9f2x/Jma1Vm5nY1mXSJOQVPK+Y5TXXCRuemN0GZL+Saz
 1b3Hzmf/+uIhzqRb6fUN6Xv6P/D+2QfyG6pvRQucpv3VsVDvbH3SIofO62gGEqhah56h
 VEdTC6bDTs9Emu63LK8r4o/80ChiOOt/9T5zzJDXVjK+meTDycA9ws4Nr2i8Mcx5gLBz
 G9E4aL7AeSMlR0/AurtdYynUmCgAcCVKckuoJLiJP8qSLhiXcg4OAx4/jZRa2t+gfFRy
 tNIA==
X-Gm-Message-State: AB4q+uHenBf8wd5Fs+zyyglKdYVsFH4YlCENyEN9Mh1tJmtECcGTcTei
 bySkyf/gloNtHeh8QtwsuSwa57Pd/rCm641/N4GNK8MsgxSJQlABC+gptsWr1av9fEc=
X-Gm-Gg: AZFdTZfLYcZuxPRVriFVuUxBgn66xoukdrFMWf8OADYEYZNSr04v2IQDUFAJKh4dfm8
 B02yW8pfhGUn4hoL8V0oxS2oIrEvOViQwx0mTB/xYVGo5JSBEnuYl1HiM17rQ1fgSOH0myWww67
 QDkt89hI1UQK3U3aeh4rgEtQr0smPbzbMUyKznCFhELPXIz5akPLOJmaESzN6y9FFJ/+gaWVnuz
 OEQbHT41m6oOveEx+3ikIFlHsNIIU9PKJsyBw1NR6XLjRXEgtXBL0Ve36cm0BTUbXgfCSdeTOmv
 sIDdfLKyG8n4zuz64nU2ln/8STEBIK5rAuu6QAfi1h8Wh6ALK/f1KGK2Imw/p4SwCaVOHtn+dLM
 bK/QAf9TLulKkNcoK+c61FKXp9f3fBVdNtNhhzkrRzI+SD4oU10+YrO9dx8Lly2JpuJlKXfNoN+
 OMhg5SHA4OdbzC3nWFgG0n8yyk/aw5A/ox/iL0JRSvLnwILAKMr/9+WlOX7bFWBiucrAt/t0fI1
 MkStiipQkmgashUL8FvNmXuVVbeaL7OMQpd6Q50saudR27rw/8LzQ5wI2c0DDWlQ4ZD7VH+KoWc
 Y/pPPyqJoxj/lTSwwDfblcobdpzR+QlSOYcYsFNXOiRVf/ArI9s=
X-Received: by 2002:a17:90b:3f87:b0:3a0:d7f2:5a58 with SMTP id
 98e67ed59e1d1-3bbbaead430mr4301715a91.3.1798070620157; 
 Wed, 23 Dec 2026 16:03:40 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b092c858sm24597554a91.15.2026.12.23.16.03.38
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 16:03:39 -0800 (PST)
Date: Thu, 24 Dec 2026 08:03:36 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Message-ID: <ayxhWNks9JJYOGRR@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH] toolchain/toolchain-wrapper: strip host paths
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pass -fmacro-prefix-map=$(BASE_DIR)=buildroot in toolchain-wrapper
for GCC 8+ when BR2_REPRODUCIBLE is disabled. Because GCC defines
-fmacro-prefix-map only for C-family frontends (c-family/c.opt) and
warns on Fortran/D, skip it when invoked as *-gfortran or *-gdc
(Fortran/D sources are therefore left unchanged).

This prevents $(BASE_DIR) build paths from leaking into target
binaries via __FILE__, __BASE_FILE__, and __builtin_FILE() (such as
libstdc++ and glibc assertions), while preserving DWARF debug paths
for GDB and keeping $(BASE_DIR) out of TARGET_CFLAGS (avoiding leaks
into .pc and *-config files).

Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>
---
 toolchain/toolchain-wrapper.c  | 16 ++++++++++++++++
 toolchain/toolchain-wrapper.mk |  3 +++
 2 files changed, 19 insertions(+)

diff --git a/toolchain/toolchain-wrapper.c b/toolchain/toolchain-wrapper.c
index 72a540ca..731047e7 100644
--- a/toolchain/toolchain-wrapper.c
+++ b/toolchain/toolchain-wrapper.c
@@ -228,6 +228,17 @@ bool parse_source_date_epoch_from_env(void)
 }
 #endif
 
+#ifdef BR_MACRO_PREFIX_MAP
+/* -fmacro-prefix-map is only valid for C-family GCC frontends (c.opt). */
+static int is_non_c_frontend(const char *name)
+{
+	size_t len = strlen(name);
+
+	return (len >= 9 && !strcmp(name + len - 9, "-gfortran")) ||
+	       (len >= 4 && !strcmp(name + len - 4, "-gdc"));
+}
+#endif
+
 int main(int argc, char **argv)
 {
 	char **args, **cur, **exec_args;
@@ -358,6 +369,11 @@ int main(int argc, char **argv)
 			*cur++ = predef_args[i];
 	}
 
+#ifdef BR_MACRO_PREFIX_MAP
+	if (!is_non_c_frontend(basename))
+		*cur++ = BR_MACRO_PREFIX_MAP;
+#endif
+
 #ifdef BR_FLOAT_ABI
 	/* add float abi if not overridden in args */
 	for (i = 1; i < argc; i++) {
diff --git a/toolchain/toolchain-wrapper.mk b/toolchain/toolchain-wrapper.mk
index d605e41f..9cc822a5 100644
--- a/toolchain/toolchain-wrapper.mk
+++ b/toolchain/toolchain-wrapper.mk
@@ -35,6 +35,9 @@ endif
 ifeq ($(BR2_TOOLCHAIN_GCC_AT_LEAST_6),)
 TOOLCHAIN_WRAPPER_OPTS += -gno-record-gcc-switches
 endif
+else ifeq ($(BR2_TOOLCHAIN_GCC_AT_LEAST_8),y)
+TOOLCHAIN_WRAPPER_ARGS += \
+	-DBR_MACRO_PREFIX_MAP='"-fmacro-prefix-map=$(BASE_DIR)=buildroot"'
 endif
 
 # Disable -ftree-loop-distribute-patterns on microblaze to
-- 
2.39.5

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
