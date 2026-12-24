Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484C4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fwrHxLM5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HET9jkg+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02BB9607A0;
	Thu, 24 Dec 2026 18:01:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4qZRlOwkjOD; Thu, 24 Dec 2026 18:01:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 50E8660816
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135307;
	b=rvSDh8OEa9vwpExZNEQWLC+YdV6vw4ZCC0G3mGN3hs3YFrolRNYH/uSFRqTcAGZuFW2Z
	 lziwZCSkKlVDSDhMcxqhy/gBWhrYJpkqwQS592NKK9nBaZl3Xn3pQ//WFZhuA0RdRbUVV
	 EfFGtzYodwccxVAeu2XAm94arv8GcneG9gn3hD7WP3NtCek72X7SP+k77bY0+OsbuNgX7
	 scx62CAZKyxKv3QbcpnuFi2GnkIApT3jWJGeTepcKS+SxFXieRKvgpqWMJtGKBpjdqiZM
	 nlW9TqErKaODLiaE9snAFYwscqnwu64oqTdUp6+qJAf3zP/8xa7YZH44jsTAniyJ5jA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135307;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IP4H6tufauGnLRrgBZ7WEV2V9fSB5yxMKOShVp78o9Q=;
	b=RL+jv6OUqFG7DiUshm+ETKc0KoEu/+2F5ftxbJSYQXp6tLAr41NKQPbnoVYKMz+xK4nY
	 KswqqFHF5VeLCLzlSq0sY0wQK5ccEfk/SuCA//1pFRWulgdP/MHF4wIU1ZCUZMoMFS6+m
	 2BMiNAfZSOz1tX8FghDHHHktHvSPR+s9FpGSN312pmChjUVNxJV6r7Qy2lsk3SuaAu9IP
	 p+ZaWj6zOsMGOM0ikxPbtXTNr6FPSxn51rIG5A0D1zn+C+7VhLIT+AGuJcGOnylte4Qz8
	 ppLBf/GRnnQuG94kG6nGJ6/DbAbWh9uHAJJMSK4pSY+5zkqmsNSO9jSJ8zr2XBj+xsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135307;
	bh=IP4H6tufauGnLRrgBZ7WEV2V9fSB5yxMKOShVp78o9Q=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fwrHxLM53xQd/d7oktVLdfGCsPwPOFpvbaRZ0eNTOiDvHfatpEL8eGPFTfJoLivSc
	 CwlT2HAgPHvHKiUb47LRLMGmc8E3Pkdc+hqgwezj+m6ySQRu1K44trjt5xz1pOnPFp
	 kw1u5CjZiCxSrrqXIXcki34xi4dRpQ8vAROtiH+UYCoHpPqsD4DF5Llb8bT1Nxb/is
	 utgDnAdVt6qnZEv///sKh0SeyNYAZNC2xsHtNaeeO5ek+lb4sQV56LpbdQDJ9aBWoM
	 ghEyopHd3g1GRJaaAZrU4yCZzNoVZjsVvOsQeExpACe5gIfOU5MGPw+v220sVWmLvM
	 BoLevK07xYAgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 50E8660816;
	Thu, 24 Dec 2026 18:01:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA9CBBEC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DC30480B33
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GVSbC40QAQYY for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AA5F380A96
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HET9jkg+
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AA5F380A96
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8IxRf1JFTWRgn8IxBSVq; Thu, 24 Dec 2026 19:01:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135302; bh=k1v6qMy9cm/ph8jDvs4JlNB8UyPb4hRVyIz0VORZA34=;
 h=From:To:Subject:Date:MIME-Version;
 b=HET9jkg+4n/dGNC2dMwpm8N8hKQ822dg98OkVYgg2406qgX5V7Atke1W7+cURngbE
 Iygmhjcl0P/UDdo+1VD55+Fs8Wy19oW6i8ofqLz3Z+kzYZW8DZDc8dXdlRe7ZM6bs5
 4HJt/re3Q0N8eMqbgpy9nqG8Z94ypKqUoXzH8zD9Ri+0q2AptB6f/1BdgKGVn2IuNu
 HtcFwdCTgdsWj9pjuqIMwE+pSZ2sKlnsz50RVYQIlGe6RdQznHw6kWm8OYhowukhuz
 Yb/P/8Rpxse/hSOXgCfT1m6W63ln/KqV08Wz90ZDQjdSWJw77BnXEWC5/yXA2I8Mgs
 vkPYGcOoh+GvQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 24 Dec 2026 19:00:50 +0100
Message-ID: <50cf3688ccaf150cb81e1380a079dbd257e66e0a.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMLNxidW9fmA59ngGgm69asMlLM71XFNSNLQNfWf6iCd0QvKM5t1uvZJcKbHcd5n3RWi+Wstu5XaH8NlPZjLy8PwSgexV6B0epUMDT0tE7Qmu6FwhMGl
 VlIvn1FIAj1unaHhaAKpWQUnmxv8pFAO/nLmmJlhdiOCJkp9ZOk4TNXMP4jQa2RLh4Yrk5Pfcw17W2Co8jG+smfnBrsmWHLdDWue7ffw+HTC5FEU//Q5tfKM
 +8diprQhdHRM26cYn62ErV2CD+lYoauamDUXBwXgidMiXn4T1Jxe5wycJdxBEimn
Subject: [Buildroot] [PATCH 02/11] package/lua-iconv: store conversion
 descriptors as iconv_t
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Older uClibc-ng headers define iconv_t as long. Storing the descriptor
in a void pointer fails with GCC 14. Use iconv_t for the Lua userdata so
both integer and pointer descriptors work.

Fixes:
https://autobuild.buildroot.org/results/5fc58503f5d00420149e53d933e20d273d2316fc

Fixes: 07f92eeb108d ("lua-iconv: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...re-conversion-descriptors-as-iconv_t.patch | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 package/lua-iconv/0001-store-conversion-descriptors-as-iconv_t.patch

diff --git a/package/lua-iconv/0001-store-conversion-descriptors-as-iconv_t.patch b/package/lua-iconv/0001-store-conversion-descriptors-as-iconv_t.patch
new file mode 100644
index 0000000000..0935a3c8cb
--- /dev/null
+++ b/package/lua-iconv/0001-store-conversion-descriptors-as-iconv_t.patch
@@ -0,0 +1,77 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] Store conversion descriptors as iconv_t
+
+Some versions of uClibc-ng define iconv_t as long. Storing the
+descriptor as a void pointer then causes integer conversion errors
+with GCC 14.
+
+Allocate userdata of the correct type and mark closed descriptors
+with the failure value returned by iconv_open().
+
+Fixes: e1445ad0d67b ("Adicionadno arquivos")
+
+Upstream: https://github.com/lunarmodules/lua-iconv/pull/26
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/lua-iconv/luaiconv.c b/lua-iconv/luaiconv.c
+--- a/lua-iconv/luaiconv.c
++++ b/lua-iconv/luaiconv.c
+@@ -49,9 +49,6 @@
+ #endif
+ 
+ 
+-#define BOXPTR(L, p)   (*(void**)(lua_newuserdata(L, sizeof(void*))) = (p))
+-#define UNBOXPTR(L, i) (*(void**)(lua_touserdata(L, i)))
+-
+ /* Set a integer constant. Assumes a table in the top of the stack */
+ #define TBL_SET_INT_CONST(L, c) {   \
+     lua_pushliteral(L, #c);         \
+@@ -69,7 +66,7 @@
+ 
+ static void push_iconv_t(lua_State *L, iconv_t cd)
+ {
+-    BOXPTR(L, cd);
++    *(iconv_t *)lua_newuserdata(L, sizeof(iconv_t)) = cd;
+     luaL_getmetatable(L, ICONV_TYPENAME);
+     lua_setmetatable(L, -2);
+ }
+@@ -77,13 +74,7 @@
+ 
+ static iconv_t get_iconv_t(lua_State *L, int i)
+ {
+-    if (luaL_checkudata(L, i, ICONV_TYPENAME) != NULL) {
+-        iconv_t cd = UNBOXPTR(L, i);
+-        return cd;  /* May be NULL. This must be checked by the caller. */
+-    }
+-    luaL_argerror(L, i, lua_pushfstring(L, ICONV_TYPENAME " expected, got %s",
+-        luaL_typename(L, i)));
+-    return NULL;
++    return *(iconv_t *)luaL_checkudata(L, i, ICONV_TYPENAME);
+ }
+ 
+ 
+@@ -124,7 +115,7 @@
+     size_t ret = -1;
+     luaL_Buffer b;
+ 
+-    if (cd == NULL) {
++    if (cd == (iconv_t)-1) {
+         lua_pushstring(L, "");
+         lua_pushnumber(L, ERROR_FINALIZED);
+         return 2;
+@@ -205,11 +196,11 @@
+ static int Liconv_close(lua_State *L)
+ {
+     iconv_t cd = get_iconv_t(L, 1);
+-    if (cd != NULL && iconv_close(cd) == 0) {
+-        /* Mark the pointer as freed, preventing interpreter crashes
++    if (cd != (iconv_t)-1 && iconv_close(cd) == 0) {
++        /* Mark the descriptor as closed, preventing interpreter crashes
+            if the user forces __gc to be called twice. */
+-        void **ptr = lua_touserdata(L, 1);
+-        *ptr = NULL;
++        iconv_t *ptr = lua_touserdata(L, 1);
++        *ptr = (iconv_t)-1;
+         lua_pushboolean(L, 1);  /* ok */
+     }
+     else
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
