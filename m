Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90483606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 14:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L9bwCqWn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5088540C52;
	Sat, 12 Dec 2026 14:35:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bFwkPX4H4jGu; Sat, 12 Dec 2026 14:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9359840C04
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797086114;
	b=kop/NS+xPwF9cls+rwRNq1kwa7bPjRPpwNI+SuVKnwfNt1HgJlAqkDyFECAYPSpsE62W
	 kN+65nWdk5wCqps24zCwUyFo9WPc1GRIMLDU71YsqzPG41a/7zqV05+zTQ78KuBbMMXYZ
	 ePWk29KNqym/U6WVTq6lKQs/J6c88JuftYYq1qKX3qascH+qBBNytBBCtuiV5vtjsyq6v
	 mEvv51L+8i2NEP0ZIA8dkjf3mQpKLoxgiveHQPPnH0r09Cty+NIGqZ9U7DiY75WiMeWiQ
	 2H5WhtwRO2+8TisGJ4OIZtTF73QsxFrGvPMOpW9egELrkNj1ZV82tn8ySw/18kZF4Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797086114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Sj31EE8lGDsV8gC0lEwSjl/+UtEUSkFBCZnJY2RPDtQ=;
	b=aPdCu/jqqDUNWpVbmxGtkArHhy4j9jQ13rT4X/4Z5OcEMIVgWezC2QfW6NU7PLCsuJz4
	 eNrbRBS8eXTQNVtI8JqbP0YPlzbfFO9WAn9fptmbJaCDHIqkKBAfTZpt0ZqpNaYrl53JI
	 zrISUrjUy4HrzcNoVD4PIGa1B3VBCFqh4EF9XwpOIWLdcn5ZZ/v3LzMbb2e3A4dotrH+7
	 usqjn5emXqPnw4W/cLXvxXs4m4TWhb6a5pA5YOoU4pI6wBmUrirtICl37PPtyVtQoxdwU
	 tbG8e5KzpPuxXHzuS8pWFyRYHzuoZiaMMq4DUTvE9yydN78tnAR+8YC4FmYAv57+mIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797086114;
	bh=Sj31EE8lGDsV8gC0lEwSjl/+UtEUSkFBCZnJY2RPDtQ=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=L9bwCqWnOsIh9YrCtZ199G4ALsanydRwORADnZL3bKfFeLIhLswPt1/o0YggLCWih
	 yMlkm5jq8H7+FAf5NrimSLJh/qk30wsIw716YT6KMYvKW326X8JLDEVC/tm1S5OfdB
	 WtGUUtkmEPHUPANTRn3CftSOTp3ExoZVtBmJJkIVizu5kjMbdJSfBsrprHe0himVan
	 2Zd3e79TUCzrIH/N2TyjXRP+CgYwzJL4cjO5BsvpKi3Y/8CS1csMb/54HIVNgTmgKK
	 TB8pU5o0ChasKUz+GCbvkVp5Bw8DR1yFyMijSsUlFi6tr2fDrvrWkrbQ3V7HCh19Gi
	 cHzHpiqGC9uUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9359840C04;
	Sat, 12 Dec 2026 14:35:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D583325
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:35:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 70202606C4
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:35:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JPLa281BMtxD for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 14:35:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 703CE606AE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 703CE606AE
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 14:35:11 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id CD5BB2C852D0;
 Sat, 12 Dec 2026 15:35:09 +0100 (CET)
To: buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>
Date: Sat, 12 Dec 2026 15:34:57 +0100
Message-ID: <20261212143458.2171871-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/qemu: disable Xen for host-qemu
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

host-qemu's configure automatically enables Xen support when it finds a
Xen development stack on the build host.

host-qemu has no use for Xen support, so disable it explicitly, as is
already done for the target qemu.

Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/12
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/qemu/qemu.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/qemu/qemu.mk b/package/qemu/qemu.mk
index 35484f62cc..c15d4f22fd 100644
--- a/package/qemu/qemu.mk
+++ b/package/qemu/qemu.mk
@@ -546,6 +546,7 @@ define HOST_QEMU_CONFIGURE_CMDS
 		--disable-plugins \
 		--disable-png \
 		--disable-vnc-sasl \
+		--disable-xen \
 		--enable-slirp \
 		--enable-tools \
 		--disable-guest-agent \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
