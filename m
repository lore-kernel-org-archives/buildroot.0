Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEDC606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CKeuhaCJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RYEOtgHL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6593740A38;
	Fri, 25 Dec 2026 15:36:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MEeyeX3k0-RR; Fri, 25 Dec 2026 15:36:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7210340AFE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213010;
	b=hKYhHG//swALd18uzb6KlIfU+bs+1RiR5N/G1BwB+18wTKNBkBQVlvR55n6jvuEEDRUD
	 AyfmE4VtgCcEUwS2a43vifBr6BTmG6UN8V8H0EJeGP/ECYltPwIKrUDxwef4X2ESRj/pd
	 DYEmIojN0RUBTpO7McFuqWFRC0b/k23+KdENDWWVZE6TwR3WVsWpLApFok3BERrpf9NK2
	 26liF07yFhIJ2ITofUmnsQTaqkV5Zgj0kCYvB8AIhPctEjQxJ3Jvw61TdMeZA+JAQMlls
	 mT+SUhYamRxtiKDXwO8H3daLZ2ZsGApW7acRiH3br6RhaE8pxULxZPNQngtaFyU0tyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OIQpMpAWW07BphwpcO/DJuIyMcz1eLZ/scXypTIminQ=;
	b=fOtI0eQhQ5Zm5jttmRYPQqADa6SgHkZ/1FL2SBLzngJw1XfwdExd7ILoGXmCqy36m6yG
	 oQVJM3mANSSvWgNT1oZb3kT3EN9/nwDzuJEA3ZjQQTZunYGSr99xywHHJFuAkEBoElUb/
	 WrSIlXE34up4i4TkGURuS/ERTAfXrVm4BuC4VnMDLWyCcfuNUiCbEPBbBe0kK20Pdl3K9
	 kVoIVEn12YanD0e3vp1jpHKmHFl16DcswhIicaSVSVQ9xVeJoOpLAtHhWhFZpQtrtru2K
	 oWxAxWfhM7wbssMYP/PkUE0GuBjcL5rTi8hS2nYvwHTCnNP3IGTdmZxKOJB1N4h205g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213010;
	bh=OIQpMpAWW07BphwpcO/DJuIyMcz1eLZ/scXypTIminQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CKeuhaCJ729/zqPs+ESSZktPV0md9OCowEWy7UaLztiVto7siI2mBOtdNmHUMt6b2
	 SJN8zuXytnlHEdtU0y82sxnRqpwqvP+yG3hB+WCnT6f1yGivgs6pNORYjOuTFotlSA
	 YrVNeKS0beNf/7eiJ/BUbD+FARAnd8Tv4TJmUU4I2I+lmvA2jeqDYcfmfxpB2JAB3P
	 WMWGjmipzs7zfsEozSfY0lC6nyiFGl+rdanS1VclKY4Bu+ois7qXob4yKrBx+DUvcx
	 oqYPmTpjLN8eUClAmDAmTXm90miXz6O5q5U2m3N7mFQOuEzuvmKovgLUN+HJZmFOjI
	 /eKrBLAsXrHAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7210340AFE;
	Fri, 25 Dec 2026 15:36:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 304566C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2DD04400FD
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ebMmsXi5gOFZ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D77C040068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RYEOtgHL
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D77C040068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LYxrM4iLOpzh7LZxr5zR; Fri, 25 Dec 2026 16:36:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798213005; bh=Q9Cdp4plstXapwzoDfhwhI21RHOm4nCWgFyiv8fioRM=;
 h=From:To:Subject:Date:MIME-Version;
 b=RYEOtgHLWZAAn8rLwOsxCJNEdwDFA42S//nosSG4XlMLdZ/Rv/n26AjgnGlqlFkj6
 qc/NOrrSs3OwYEN4nS8mVP95vQ+VQISXY0O2His9/R7PwoAZcSpI4PNLEBuZ27T/+d
 SPz1Z+bBWOKMiv8PaoyGKdGa0+viT8jhDqZAdk70V6obA/filYcTPl0YMrMQnxdFF5
 liOqlxXowBLsv1fLYrUOs3HBWcch8LdjtQ2WBBDQcwAYuhv0SNeddLlRXHlTL9qPF1
 z80VF5/lgquNc0r6sul2wv9vyXZvvQrKwcdBcjXMG5OMt4kvFJKbBPgzkYlTPryp00
 5I8i23WWiQ+ag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Fri, 25 Dec 2026 16:36:03 +0100
Message-ID: <20261225153608.1475408-9-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD4FXmXUIkSvTb6kj+TQrRGHOl5Fz9kyw3nZrRotFDCashP0sHfLwzQSFYqN8gGhTm5ha3E0isDrQM75CZJ5GzgqLaS+CG2G89KE4+dwydtojuw8t50a
 2cADcnt7OABXQAUemSzsIsyVA2q6eTiPk1+TKizygHfgQw0VZJsQPgguSx38qgiqJbmyCzjwYgMbaJ9R6HcyJaU2HQeFLg/NXnQPz9LqocZWDkUZgHnyb1Dg
 LOXW6mC/AZMRhI7r2CyTTlhjS8JJxaB7RUTnmorRjUyZ9GwwFvEPAMnWCiL/8RfN
Subject: [Buildroot] [PATCH 09/10] package/lua-cqueues: avoid using host Lua
 headers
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The luapath script probes pkg-config before the include directory passed
via prefix. If the host has Lua development files installed, this can
add -I/usr/include/lua5.1 to the target compiler command line.

Set the Lua API and its preprocessor flags explicitly. Both Lua and
LuaJIT install their headers in the sysroot's default include path.

Fixes:
https://autobuild.buildroot.org/results/243a96753ae3c90c371ec447819269a695969824

Fixes: c96e7eb504a2 ("lua-cqueues: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/lua-cqueues/lua-cqueues.mk | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/package/lua-cqueues/lua-cqueues.mk b/package/lua-cqueues/lua-cqueues.mk
index c909d2587f..5df4d0cbce 100644
--- a/package/lua-cqueues/lua-cqueues.mk
+++ b/package/lua-cqueues/lua-cqueues.mk
@@ -16,14 +16,22 @@ ifeq ($(BR2_TOOLCHAIN_HAS_GCC_BUG_68485),y)
 LUA_CQUEUES_CFLAGS += -O0
 endif
 
+# Do not let luapath pick up host Lua headers via pkg-config. Both
+# Lua and LuaJIT install lua.h in the compiler's default include path.
+LUA_CQUEUES_MAKE_OPTS = \
+	LUA_APIS=$(LUAINTERPRETER_ABIVER) \
+	LUA$(subst .,,$(LUAINTERPRETER_ABIVER))_CPPFLAGS=
+
 define LUA_CQUEUES_BUILD_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE1) $(TARGET_CONFIGURE_OPTS) \
 		CFLAGS="$(LUA_CQUEUES_CFLAGS)" -C $(@D) \
+		$(LUA_CQUEUES_MAKE_OPTS) \
 		prefix="$(STAGING_DIR)/usr" all$(LUAINTERPRETER_ABIVER)
 endef
 
 define LUA_CQUEUES_INSTALL_TARGET_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE1) $(TARGET_CONFIGURE_OPTS) -C $(@D) \
+		$(LUA_CQUEUES_MAKE_OPTS) \
 		DESTDIR="$(TARGET_DIR)" prefix=/usr install$(LUAINTERPRETER_ABIVER)
 endef
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
