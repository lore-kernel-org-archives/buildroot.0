Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90117606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 11:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kW5sR1dO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=KtP3M8n6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E3FB405CB;
	Tue,  8 Dec 2026 11:53:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TruTruYRFzQm; Tue,  8 Dec 2026 11:53:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EBFD4405C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796730829;
	b=HGljcJJ8RGlF3Aro1AbSgEg9Y4zv+hHRAz/4gULCRuE5BaZkIVwMkUiORnGdD6DSiI3n
	 New6AJHO3w4FM2vc5m4YJP/rKsI3lEfTX0No8QgvkwHoSokvHukp1l2u5adE2pz87gyKb
	 +nPPsvzxvMv1fMv9VhZArnNbMGxZ5pHp50zwcfHCVxnnuoEV6QD+5N8EZWr/basiMjhKm
	 ak0JgjS0n7YJvVfq93QEzpUq0sxWReBx4CxWfQY9NfHnNUFsorKfES4sx+SzKbFdujaL2
	 xdsMmIPBZwGZJ9YfYP1VXLZhg46WSsFYeg96VrHD06LP1f1Oq9n+2RXKL+/KWZzcZTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5NlE43xOcDI01sG34GuC3KHe0yGZHKqfYaRUrn9OGCs=;
	b=J6L8KPTH6j1WqyyaCNacGKgrcZQWOcV3Kcl8EB8d1saN1I0j0qJjHT1AdvZX1WjLJjCz
	 DN2IKpszSrUF9EE99O2GOWgGowxORJGyzu/7LpNiSwcIDdeRBOP+VkAWSBIczw+Bu8jLx
	 w7LWIGloB8R1FlPRe8CllQ3DaT8WflfZfhoOZbSUPhgXQdKZBgEIYYSzyC/dHKuv5XSUc
	 dKOLUWFDqTGHGbVD1KDZr99SXAEL+HjsDYmCsP2OJ9KAnHO2U3hhTyJyFLWKtCSIZu8py
	 AoWysIkEeUihRuF6uEEnqM0aKMGI7UOsCa8OX5kx+GmxTtURILqHDrOUzQ9TI618qqw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796730829;
	bh=5NlE43xOcDI01sG34GuC3KHe0yGZHKqfYaRUrn9OGCs=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=kW5sR1dONTdHQ1d+DNrX3g0hto2Y/IW4UYQ4axf8JRbhVeiMggnNmAn6cNDLBY96Y
	 SWpKZhicbRQxolHnviy1GHbU7C8Jxc1XR2o/UWRrdHS2f/Yy+VvJk7GebKrAeM1kkL
	 KcWjIARtUdN9QvJbO2KoQ+m+lQW7L0GP7SrABbVgTTS9SE0yNVAWW3LPdOQDe2V08H
	 rsR828P3lD1ixfmcjbmlcOGHJCvkMBsNJFGb3+b/TmfOhXKeR1iAgsowqZdhr5y4IL
	 ESud2Y3QUfFLfImGBsuHh6hve91jPqEBjUbXLajDGOpsK8vX4RVce41LadhsfaFjGQ
	 r/pncoyl4SKZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EBFD4405C0;
	Tue,  8 Dec 2026 11:53:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C74C95F
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:53:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5E555400F1
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:53:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id graPbvSkf1eF for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 11:53:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 54855400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=KtP3M8n6
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 54855400AD
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 11:53:43 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c5235be7be9so645966066b.2
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 03:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796730821; x=1797335621; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2f0XFHAWhP0oRyiUffRTuwU2+XQGF0bAjEL+pYrCEQM=;
 b=KtP3M8n6zlHeaFj1M0ElRswHcXvZ5ykCqfBhbVtlLe4AlBXiSqFa3Tn96aPWBwCXIX
 waPJu17tTfvC43VVVQXY0R1qiL07hEnCrH4eFArGP3BoFkqJjoP9qWvVbjdJcSOw8ZiQ
 x9N8EouECsNraDe5oTeK9VrzKDkAuf3FLk2CTHG22kmq/fppx1bx6+7E5HCJvxLhM5xh
 auWJ3nuWNw8lFE2DRz6H3VzV3+/BWqAVQYlWGScVvjYHMCWHCPjn3iDFDDNTwKzZIZWv
 0gJDoEkrZ0AG/XqoGeIRd2uwoNN4h185ICIX6EBJJEO4fsKfAMi2bHva8Hd1iWJjPfjV
 Snxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796730821; x=1797335621;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2f0XFHAWhP0oRyiUffRTuwU2+XQGF0bAjEL+pYrCEQM=;
 b=n4YYaqiK2hLEJhAFNRPgJJ4zk0WH2Y7x/ybmDh79NJPbf6taNW9ZxrZZCOourEEGC0
 ConchVk9+xF56WTpmm9ePviKOuul+eYDxpMoDwydD68JmbZutLyDtKg/tv66cOOX17u+
 zdyh9X7TD6mAoDaiskMQNARBcSbIunuOaJCHWR31e5iRXRKqjeDj8AJujY60hpJaI+bL
 zRGk24y7Hs8jTpRHwgF1IFKyvOqo04EsZEDGlJcL/BWhj8Gla2QBNS6trOx/+0Vh1HeO
 NrMqNwYBjg9QlOKbsLfHLm+N72lGX+j0qvLN84CtmXUtAwdA2GKX13PetuMrwetpqv7y
 9ZeA==
X-Gm-Message-State: APuU4Z9g59aOACLmtfFKRlypxja60/Ta2nvOXekTCIfjvXNRl4tTVo3Z
 b0aREkPFHAVjs56qsJGV2dhLJoL7iL3k1fiWN7YtlQw0EHZ/9rMK9kNkfWaBdA==
X-Gm-Gg: AZFdTZd5hLdB8VtBrsEFqwVDKu5sdw3Rjt+BWPy76TH+yJv6d82zFQVkISH7pmvPudY
 UZcOdFkDDTLyAHK3jEs6xNN4rmFc/aJNR6ucZTmUaaydnWUMxzi2jgxT4+ar2sU8mOVoI+S+lPd
 EuC4ZH+T8g+3QXOdf6a8duuINvv+RNlID9j6PAp1ogvGTM8GOxNFGVGUkVck1KBtO0F12HTBAqj
 p0CG9OyBTCa+RoLmPCLO4vA9XbmRCcMrFGqPYrOZbihw/WCt1Ua1XQsleiEBEeTwTRQm4D8aYoQ
 A3JzR5t/EctEFj5Z2e5Rc4oX5goU23Hr5w1rHafMxnGPzDLDbGItwPX5LrGZuGu0gpgodYQ4TGq
 1qn/Q3Mcoz4XUrMX1T29jJr5Jn83YTvdoMwR7LirXTO6nVR9URKTm+7z13nhBXivaIuSekURBsD
 2tiDjDH9it79sBuCf9XaFumPknQr3nYO/2P+BTbbPPwZvMBQ82zauZwaX2O5srJpPuOWCo0Iy9s
 iv6fL1qJJrlDUOI0hmEqyeGa18pIErVfzDTorWue57Xdk98I7LeWnFAuB4kEzguDIGfocsTuZcV
 xn5lnQfDSEt6YLaDznD51KOo0S/Vr5C2qh5etkwDmDpDzxJm95cZODhqIC4yHdpOF29ROGDcJY8
 +SFbAFcN8
X-Received: by 2002:a17:907:3d8b:b0:c55:732e:837a with SMTP id
 a640c23a62f3a-c55732e86demr202607166b.1.1796730821428; 
 Tue, 08 Dec 2026 03:53:41 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c558f8b0d43sm5019366b.60.2026.12.08.03.53.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:53:40 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 12:53:39 +0100
Message-Id: <20261208115340.2720885-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/zynaddsubfx: add mxml 4.x support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Pierre-Jean Texier <texier.pj2@gmail.com>, Julien Olivain <ju.o@free.fr>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport upstream commit f57e0ce3a56a ("Support MXML4, if available"),
which makes the build look for mxml4.pc first and adapts XMLwrapper to
the mxml 4.x API, while keeping mxml 3.x support.

This is needed for the upcoming mxml bump to 4.x, which installs the
library as libmxml4 with an mxml4.pc file, so that without this patch
the configure step fails with:

  -- Checking for module 'mxml'
  --   Package 'mxml' not found

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - rebased on master, no changes

 .../0005-Support-MXML4-if-available.patch     | 328 ++++++++++++++++++
 1 file changed, 328 insertions(+)
 create mode 100644 package/zynaddsubfx/0005-Support-MXML4-if-available.patch

diff --git a/package/zynaddsubfx/0005-Support-MXML4-if-available.patch b/package/zynaddsubfx/0005-Support-MXML4-if-available.patch
new file mode 100644
index 0000000000..388c4375b0
--- /dev/null
+++ b/package/zynaddsubfx/0005-Support-MXML4-if-available.patch
@@ -0,0 +1,328 @@
+From f57e0ce3a56ab508cce8946f78c94de91ed9c313 Mon Sep 17 00:00:00 2001
+From: Johannes Lorenz <j.git@lorenz-ho.me>
+Date: Sun, 12 Jan 2025 15:33:11 +0100
+Subject: [PATCH] Support MXML4, if available
+
+Improve comments
+
+MXML4: Free memory
+
+Fixup test, so it works on mxml3 and 4
+
+Fix MessageTest for MXML4
+
+Upstream: https://github.com/zynaddsubfx/zynaddsubfx/commit/f57e0ce3a56ab508cce8946f78c94de91ed9c313
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ src/CMakeLists.txt        |  5 ++-
+ src/Misc/XMLwrapper.cpp   | 93 +++++++++++++++++++++++++++++++--------
+ src/Tests/MessageTest.cpp | 16 +++----
+ src/Tests/PluginTest.cpp  | 21 ++++++++-
+ 4 files changed, 104 insertions(+), 31 deletions(-)
+
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 396f28fe..555825d4 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -33,7 +33,10 @@ if(PKG_CONFIG_FOUND AND NOT (${CMAKE_SYSTEM_NAME} STREQUAL "Windows"))
+     pkg_check_modules(NTK_IMAGES ntk_images)
+ 
+     pkg_check_modules(FFTW3F REQUIRED fftw3f)
+-    pkg_check_modules(MXML REQUIRED mxml)
++    pkg_check_modules(MXML mxml4)
++    if(NOT MXML_FOUND)
++        pkg_check_modules(MXML REQUIRED mxml)
++    endif()
+ 
+     pkg_search_module(LASH lash-1.0)
+     mark_as_advanced(LASH_LIBRARIES)
+diff --git a/src/Misc/XMLwrapper.cpp b/src/Misc/XMLwrapper.cpp
+index e1c55a49..b34c843c 100644
+--- a/src/Misc/XMLwrapper.cpp
++++ b/src/Misc/XMLwrapper.cpp
+@@ -32,9 +32,30 @@ namespace zyn {
+ int  xml_k   = 0;
+ bool verbose = false;
+ 
+-const char *XMLwrapper_whitespace_callback(mxml_node_t *node, int where)
++#if MXML_MAJOR_VERSION <= 3
++// Mimic datatypes present in mxml4 for compatibility
++typedef int mxml_ws_t;
++typedef int mxml_descend_t;
++// Mimic typenames present in mxml4 for compatibility
++constexpr int MXML_DESCEND_ALL = MXML_DESCEND;
++constexpr int MXML_DESCEND_NONE = MXML_NO_DESCEND;
++constexpr int MXML_TYPE_OPAQUE = MXML_OPAQUE;
++constexpr int MXML_TYPE_ELEMENT = MXML_ELEMENT;
++constexpr int MXML_TYPE_TEXT = MXML_TEXT;
++#endif
++
++const char *XMLwrapper_whitespace_callback(void*, mxml_node_t *node, mxml_ws_t where)
+ {
++#if MXML_MAJOR_VERSION >= 4
++    // New node types in MXL4
++    if(mxmlGetDirective(node))  // "?xml" directive
++        return "\n";
++    else if(mxmlGetDeclaration(node))  // "!DOCTYPE" declaration
++        return nullptr;
++#endif
++
+     const char *name = mxmlGetElement(node);
++    assert(name);
+ 
+     if((where == MXML_WS_BEFORE_OPEN) && (!strcmp(name, "?xml")))
+         return NULL;
+@@ -67,13 +88,21 @@ const char *XMLwrapper_whitespace_callback(mxml_node_t *node, int where)
+     return 0;
+ }
+ 
++#if MXML_MAJOR_VERSION <= 3
++// Wrapper, because int and mxml_ws_t are different types
++inline const char *XMLwrapper_whitespace_callback(mxml_node_t *node, int where)
++{
++    return XMLwrapper_whitespace_callback(nullptr, node, where);
++}
++#endif
++
+ //temporary const overload of mxmlFindElement
+ const mxml_node_t *mxmlFindElement(const mxml_node_t *node,
+                                    const mxml_node_t *top,
+                                    const char *name,
+                                    const char *attr,
+                                    const char *value,
+-                                   int descend)
++                                   mxml_descend_t descend)
+ {
+     return const_cast<const mxml_node_t *>(mxmlFindElement(
+                                                const_cast<mxml_node_t *>(node),
+@@ -92,16 +121,22 @@ XMLwrapper::XMLwrapper()
+     minimal = true;
+     SaveFullXml=false;
+ 
+-    node = tree = mxmlNewElement(MXML_NO_PARENT,
+-                                 "?xml version=\"1.0f\" encoding=\"UTF-8\"?");
++    node = tree = mxmlNewXML("1.0");
++    assert(node);
+     /*  for mxml 2.1f (and older)
+         tree=mxmlNewElement(MXML_NO_PARENT,"?xml");
+         mxmlElementSetAttr(tree,"version","1.0f");
+         mxmlElementSetAttr(tree,"encoding","UTF-8");
+     */
+ 
+-    mxml_node_t *doctype = mxmlNewElement(tree, "!DOCTYPE");
+-    mxmlElementSetAttr(doctype, "ZynAddSubFX-data", NULL);
++    mxml_node_t *doctype =
++#if MXML_MAJOR_VERSION <= 3
++        mxmlNewElement(tree, "!DOCTYPE");
++        mxmlElementSetAttr(doctype, "ZynAddSubFX-data", NULL);
++#else
++        mxmlNewDeclaration(tree, "DOCTYPE ZynAddSubFX-data");
++#endif
++    assert(doctype);
+ 
+     node = root = addparams("ZynAddSubFX-data", 4,
+                             "version-major", stringFrom<int>(
+@@ -164,7 +199,7 @@ bool XMLwrapper::hasPadSynth() const
+                                        "INFORMATION",
+                                        NULL,
+                                        NULL,
+-                                       MXML_DESCEND);
++                                       MXML_DESCEND_ALL);
+ 
+     mxml_node_t *parameter = mxmlFindElement(tmp,
+                                              tmp,
+@@ -204,7 +239,15 @@ char *XMLwrapper::getXMLdata() const
+ {
+     xml_k = 0;
+ 
++#if MXML_MAJOR_VERSION <= 3
+     char *xmldata = mxmlSaveAllocString(tree, XMLwrapper_whitespace_callback);
++#else
++    mxml_options_t *options = mxmlOptionsNew();
++    mxmlOptionsSetWhitespaceCallback(options, XMLwrapper_whitespace_callback, /*cbdata*/nullptr);
++    char *xmldata = mxmlSaveAllocString(tree, options);
++    mxmlOptionsDelete(options);
++#endif
++
+ 
+     return xmldata;
+ }
+@@ -317,8 +360,15 @@ int XMLwrapper::loadXMLfile(const string &filename)
+     if(xmldata == NULL)
+         return -1;  //the file could not be loaded or uncompressed
+ 
++#if MXML_MAJOR_VERSION <= 3
+     root = tree = mxmlLoadString(NULL, trimLeadingWhite(
+-                                     xmldata), MXML_OPAQUE_CALLBACK);
++                                           xmldata), MXML_OPAQUE_CALLBACK);
++#else
++    mxml_options_t *options = mxmlOptionsNew();
++    mxmlOptionsSetTypeValue(options, MXML_TYPE_OPAQUE);
++    root = tree = mxmlLoadString(NULL, options, trimLeadingWhite(xmldata));
++    mxmlOptionsDelete(options);
++#endif
+ 
+     delete[] xmldata;
+ 
+@@ -330,7 +380,7 @@ int XMLwrapper::loadXMLfile(const string &filename)
+                                   "ZynAddSubFX-data",
+                                   NULL,
+                                   NULL,
+-                                  MXML_DESCEND);
++                                  MXML_DESCEND_ALL);
+     if(root == NULL)
+         return -3;  //the XML doesn't embbed zynaddsubfx data
+ 
+@@ -384,8 +434,15 @@ bool XMLwrapper::putXMLdata(const char *xmldata)
+     if(xmldata == NULL)
+         return false;
+ 
++#if MXML_MAJOR_VERSION <= 3
+     root = tree = mxmlLoadString(NULL, trimLeadingWhite(
+-                                     xmldata), MXML_OPAQUE_CALLBACK);
++                                           xmldata), MXML_OPAQUE_CALLBACK);
++#else
++    mxml_options_t *options = mxmlOptionsNew();
++    mxmlOptionsSetTypeValue(options, MXML_TYPE_OPAQUE);
++    root = tree = mxmlLoadString(NULL, options, trimLeadingWhite(xmldata));
++    mxmlOptionsDelete(options);
++#endif
+     if(tree == NULL)
+         return false;
+ 
+@@ -394,7 +451,7 @@ bool XMLwrapper::putXMLdata(const char *xmldata)
+                                   "ZynAddSubFX-data",
+                                   NULL,
+                                   NULL,
+-                                  MXML_DESCEND);
++                                  MXML_DESCEND_ALL);
+     if(root == NULL)
+         return false;
+ 
+@@ -531,11 +588,11 @@ void XMLwrapper::getparstr(const string &name, char *par, int maxstrlen) const
+         return;
+     if(mxmlGetFirstChild(tmp) == NULL)
+         return;
+-    if(mxmlGetType(mxmlGetFirstChild(tmp)) == MXML_OPAQUE) {
++    if(mxmlGetType(mxmlGetFirstChild(tmp)) == MXML_TYPE_OPAQUE) {
+         snprintf(par, maxstrlen, "%s", mxmlGetOpaque(mxmlGetFirstChild(tmp)));
+         return;
+     }
+-    if((mxmlGetType(mxmlGetFirstChild(tmp)) == MXML_TEXT)
++    if((mxmlGetType(mxmlGetFirstChild(tmp)) == MXML_TYPE_TEXT)
+        && (mxmlGetFirstChild(tmp) != NULL)) {
+         snprintf(par, maxstrlen, "%s", mxmlGetText(mxmlGetFirstChild(tmp),NULL));
+         return;
+@@ -555,11 +612,11 @@ string XMLwrapper::getparstr(const string &name,
+     if((tmp == NULL) || (mxmlGetFirstChild(tmp) == NULL))
+         return defaultpar;
+ 
+-    if(mxmlGetType(mxmlGetFirstChild(tmp)) == MXML_OPAQUE
++    if(mxmlGetType(mxmlGetFirstChild(tmp)) == MXML_TYPE_OPAQUE
+        && (mxmlGetOpaque(mxmlGetFirstChild(tmp)) != NULL))
+         return mxmlGetOpaque(mxmlGetFirstChild(tmp));
+ 
+-    if(mxmlGetType(mxmlGetFirstChild(tmp)) == MXML_TEXT
++    if(mxmlGetType(mxmlGetFirstChild(tmp)) == MXML_TYPE_TEXT
+        && (mxmlGetText(mxmlGetFirstChild(tmp),NULL) != NULL))
+         return mxmlGetText(mxmlGetFirstChild(tmp),NULL);
+ 
+@@ -684,8 +741,8 @@ std::vector<XmlNode> XMLwrapper::getBranch(void) const
+     std::vector<XmlNode> res;
+     mxml_node_t *current = mxmlGetFirstChild(node);
+     while(current) {
+-        if(mxmlGetType(current) == MXML_ELEMENT) {
+-#if MXML_MAJOR_VERSION == 3
++        if(mxmlGetType(current) == MXML_TYPE_ELEMENT) {
++#if MXML_MAJOR_VERSION >= 3
+             XmlNode n(mxmlGetElement(current));
+             int count = mxmlElementGetAttrCount(current);
+             const char *name;
+@@ -705,7 +762,7 @@ std::vector<XmlNode> XMLwrapper::getBranch(void) const
+ #endif
+             res.push_back(n);
+         }
+-        current = mxmlWalkNext(current, node, MXML_NO_DESCEND);
++        current = mxmlWalkNext(current, node, MXML_DESCEND_NONE);
+     }
+     return res;
+ }
+diff --git a/src/Tests/MessageTest.cpp b/src/Tests/MessageTest.cpp
+index ef7558df..f6810a2f 100644
+--- a/src/Tests/MessageTest.cpp
++++ b/src/Tests/MessageTest.cpp
+@@ -105,22 +105,16 @@ class MessageTest
+             mw->transmitMsg("/presets/copy", "s", "/part0/kit0/adpars/VoicePar0/FMSmp/");
+ 
+             TS_ASSERT_EQUAL_STR("Poscilgen", mw->getPresetsStore().clipboard.type.c_str());
+-            // a regex would be better here...
+-            // hopefully, mxml will not change its whitespace behavior
+-            assert_non_null(strstr(mw->getPresetsStore().clipboard.data.c_str(), "<par name=\"base_function_par\" value=\"32\" />"),
+-                    "base_function_par at right value", __LINE__);
+-
+-            /* // better test this without string comparison:
++	    //Use XMLwrapper to validate copied XML
+             {
+                 XMLwrapper xml;
+                 bool couldPutXml = xml.putXMLdata(mw->getPresetsStore().clipboard.data.c_str());
+                 TS_ASSERT(couldPutXml);
++		xml.enterbranch("Poscilgen");
+                 unsigned char copiedBasefuncPar = xml.getpar127("base_function_par", 0);
+-                TS_ASSERT_EQUALS(copiedBasefuncPar, 32);
+-            }*/
+-
+-            //printf("clipboard type: %s\n",mw->getPresetsStore().clipboard.type.c_str());
+-            //printf("clipboard data:\n%s\n",mw->getPresetsStore().clipboard.data.c_str());
++		xml.exitbranch();
++                TS_ASSERT_EQUAL_INT(+copiedBasefuncPar, 32);
++            }
+ 
+             TS_ASSERT_EQUAL_INT(osc_dst.Pbasefuncpar, 64);
+             TS_ASSERT_EQUAL_INT(osc_oth.Pbasefuncpar, 64);
+diff --git a/src/Tests/PluginTest.cpp b/src/Tests/PluginTest.cpp
+index 665a7311..dd0c4214 100644
+--- a/src/Tests/PluginTest.cpp
++++ b/src/Tests/PluginTest.cpp
+@@ -15,6 +15,7 @@
+ #include <cstdlib>
+ #include <iostream>
+ #include <fstream>
++#include <regex>
+ #include <string>
+ #include "../Misc/MiddleWare.h"
+ #include "../Misc/Master.h"
+@@ -228,12 +229,30 @@ class PluginTest
+ 
+         void testLoadSave(void)
+         {
++            // Do the load/save
+             const string fname = string(SOURCE_DIR) + "/guitar-adnote.xmz";
+-            const string fdata = loadfile(fname);
++            string fdata = loadfile(fname);
+             char *result = NULL;
+             master[0]->putalldata((char*)fdata.c_str());
+             int res = master[0]->getalldata(&result);
+ 
++            // Fixup, because d44dc9b corrupted guitar-adnote.xmz:
++            // Replace "1.0f" with "1.0" and "UTF-8" with "utf-8" in `<?xml...`
++            fdata = std::regex_replace(fdata,
++                                       std::regex(R"(<\?xml version="1\.0f" encoding="UTF-8"\?>)"),
++                                       R"(<?xml version="1.0" encoding="utf-8"?>)");
++
++            // Fixups, because guitar-adnote.xmz was saved with MXML3
++#if MXML_MAJOR_VERSION >= 4
++            // guitar-adnote has tags ending on " />" - we remove the space
++            fdata = std::regex_replace(fdata, std::regex(" />"), "/>");
++            // Remove trailing newline
++            if (fdata.size() >= 1 && fdata[fdata.size() - 1] == '\n') {
++                fdata.pop_back();
++            }
++#endif
++
++            // Checks
+             TS_ASSERT_EQUAL_INT((int)(fdata.length()+1), res);
+             TS_ASSERT(fdata == result);
+             if(fdata != result)
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
