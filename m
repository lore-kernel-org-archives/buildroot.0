Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4C0606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 20:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fOxPBLS/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=C8FoYWDx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7915A82351;
	Fri, 18 Dec 2026 20:50:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bpa0LJjzoO4i; Fri, 18 Dec 2026 20:50:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA59E82358
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797627010;
	b=O/TDmktR179qTG/kW5/8Ky1kh03bjxAudeBuG3f+bXaS6h2LEbPUTy9E3GLwp/ItnXnr
	 kYSbG1NTfMBHIM/ZIu3l0TdlC9NG0qH6YczBk15nIGR4AP/kIf5PcirMTL79+HAp7Eeqf
	 +jZ8vXDq/07iXVa5dkRv26GMUPr/+cQFNafn+KTUFk0bKusn3eTVOkcma9bo4MoljxW7S
	 RPfYbv5ZrQrvICvTzRWmaoACo5pDqynIcdO1XFzXbv44fJzz/pUjapfFiWBJknfNwkkLN
	 HAWwKArpAF/g+kfLt3nFzQiB13dVLJUmXn3cE2zhmtvBPlVIqzl3/3jVOcxDv3HA/qQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797627010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=SvPZ90XwENWcAOD2pUXRlrdkO2u3oYH02iElzKIJkPk=;
	b=TzyJdf+fCjXWYduzZKSwBWSSIyfyxJbwyIRDDRNaHF27UhApZpU1MfI+7lp+a/nn4pTK
	 hgHGilo1LJz3R1lGIJmrtDAZHG5+fuiHDwQCQUNUHrF/71iyeML4L/oZ9lqBaSamFfTD+
	 b6altplJbO8T+TEdzG6ZeucUcU9JVhp0ckqIiMvVLlKF8UcriP+/wNlF0hMqZMEJ41Jno
	 d69ymAdobyUT5GwLNELJCaBIIwe4mpqRM1FdVTMNZ+TMhtTVINYIgVOkBrnbIEU+p508T
	 dGIhT8OzNuxz5qPkfO1eXquUj+9oBUex9MVEk5dXmORKfrpVsHEY+Geq7BRwOWqHxVw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797627010;
	bh=SvPZ90XwENWcAOD2pUXRlrdkO2u3oYH02iElzKIJkPk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fOxPBLS/2UCY9LekqOBYnrv2bv7/XejpxWgzQpbR9pa9XC//okJ++ZpPGgWfqE1Qc
	 WTV2XWqBty0YZNw9WnObqmEOfrLBEGWKVjycvkFAXLmImG7Hi47pVijsy1ZOqMzd6R
	 el/MCKoRC+R+PB0E6ky9/Q/s1iF0HAbfokB7VoUU1VgOGH+dgeybAwKmrX77WbMl1t
	 DlYTv9BBIWwHesY/3HjKigXmp/WSCax87NLzEYcR0h7ju2QgztcJiA8uqPCwTGDsM2
	 wbV40/yJBVc8L7RXWrTzSRbb/bgTRf/+qf30ScQ3/31kJgjdY7EtwU/FRCK//6bHea
	 yeQ+zq+TfdWWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA59E82358;
	Fri, 18 Dec 2026 20:50:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C3791A6
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:50:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 39C4141026
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:50:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WZlGy6JSHUV8 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 20:50:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB8B140D41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=C8FoYWDx
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB8B140D41
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 20:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797627005;
 bh=DGHuKYPTTnD/YlBUfxTaulvFRVoNaH1QnQcGlYOOqcs=;
 h=From:To:Subject:Date:From;
 b=C8FoYWDxkfnpFsEmbM8MCc3fIb0jlww3tsgeuvyYd0oQbdDusjCY7LlZzjEbw5ynk
 6vUJW5taBC7wr4qT1/K3wzMTeobgkNL8xpvekb2zZBGr6kl1nZNG/m+Bb83uVhw9JT
 KxoxaWtjvOe3R87qmji9XHh3nhmAmkB2v9HwiUlc5VhN+M8Uf09gs4r06or8/3gZLS
 oxCMUrU/EvquofHF4A0vZ8afVwwAjSFlSwTQSAyhtPBdwImDvKY2MGF7KPzqT52gJk
 ulfJ9nx7hvrzj4Wr3ObHVck0zbTvNE8BsWslIZzK1JBvwTrRRBEYPQbCPzNFxnom/w
 RRBsEHGo15xBA==
X-KAS-Sym: v3:f51bdf72230551df:bHJRQL5qsW4YZOW1iJAOB79FsfWHru+crSCNIc6ou8O+V
 OBU5282rJhaqEnIuPPhjDV1GaVh1hlFqSi3Uj1cLt/DP5g6Ce3hCa3uZzWP+9E80jkhsR9jX9eC
 5jHFm9ejokWZ1Y4Sq9yUn9AHs4jZZVBHnHBZNx9IDvNi22oMWntgZpAxmr0eH40vPWYlTKeiHQs
 x88jfpI2y0oPkM8Sl+r0Azf1gpusC2LwRiHJUeNh87Tt78sC8BkyXGZT4HyNpMo73ebzEooq2rg
 7DpL33m5cW7Oz5xeBKmjwjqZ4ZXRwZGg+QKctakk6ZSmFlhOTHu2ubJHpREStfvqHkNQv67Q==:
 JcwjiCBqQ87D35CCLzqkz7xadBKxdRhpe+/C2lAG98J4XTBDniHcrHImLISUX5/43sDEHJEdmOY
 H21QmF+mnG549U+n8lq+4DREWsD2YhNV1BnBqLZsA4Nxiqhj5KLVLIYp6KHNs5iwNLAHLSMvVKM
 PD2uqY7bGi0h1dECMBlrJTQaf4J0LAMpXy1ZXI2EQsh0POMGOYyacguzibl5+ePY0fPD3e5Nhsc
 7M5YX/S27v3wNUWgng6NEF5nTP4k6LQgv0NuSnAKcszEKwGj2N51LCe90fwEEnCanlttrGOR0pf
 3Mjie8+G0XmAmOR+sf8qXzwWhZD/6dVBD0J6eUQUVFLrYvseQCTDd+G38naKBWOiv7D3Y5EMZ10
 d3Rm58MIbWYYhs8lXp6q0HhGFkDa0IDsV2RrDE8qu0H0aUbFfRl+tuIkgknzNT1eV7JFBC/blEL
 PnD91/HDm4+ULTnpzfejC45sPfQlUiHw0g8nb2Z5/IN6nlAIRyJgYJG2yKFQaSRFfYaoVUrGx9i
 DTPsdcycP56GjS8ks+CnAAiw78G7J30F05sEmPNGC4cXc57BhZNj0JYg9BPF5OpT1HHiUwtNmMV
 D4KXSbQMBvcaZ1G612GSoNdXTs1UhIcUlq2KqKnScmaoR1zbLrV+TyP+eQ2ldZoDpdzEzWruMD2
 t2gRggw65nc2rNw==
Received: from fli4l.lan.fli4l (p5b3a0bfb.dip0.t-ipconnect.de [91.58.11.251])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 92B58A4C07BA
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 21:50:05 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:57340)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xeetx-000000002ja-0Ijc
 for buildroot@buildroot.org; Fri, 18 Dec 2026 21:50:05 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 21:50:05 +0100
Message-ID: <20261218205005.1264098-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/1] package/samba4: security bump version to
 4.25.4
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://www.samba.org/samba/history/samba-4.25.4.html

This is a security release in order to address the following defects:

CVE-2026-151236:
talloc array functions truncate large element counts to 32 bits

CVE-2026-135115:
Local privilege escalation via ncalrpc_as_system

CVE-2026-125632:
Unauthenticated heap disclosure in the svcctl RPC service

CVE-2026-125636:
Samba AD DC checks userAccountControl as a decimal value but stores it
as octal or hexadecimal, allowing a domain takeover

CVE-2026-135112:
Samba AD DC checks only the first of several primaryGroupID values in a
modify request, allowing a domain takeover

CVE-2026-142144:
Samba AD DC numeric attribute OIDs allow duplicate objectClass elements
in an LDAP add request, allowing a domain takeover

CVE-2026-142146:
Samba AD DC paged LDAP searches with numeric attribute OIDs use freed
memory

CVE-2026-142145:
Samba AD DC frees a running search while it replaces extended DNs in a
modify request

CVE-2026-142149:
Anonymous LDAP search request causes a double free in the AD DC LDAP
server

CVE-2026-120375:
Unauthenticated clients can make AD DC services allocate up to 256 MB
per connection

CVE-2026-135113:
Pre-authentication heap overflow in the AD DC LDAP server

CVE-2026-142147:
Heap overflow in the Heimdal KDC while decoding the transited field of a
ticket

CVE-2026-154253:
Heap overflow in the Heimdal Unicode string preparation, reachable
through PKINIT

CVE-2026-154254:
Heimdal interprets Kerberos addresses from the network as internal
structures with pointers

CVE-2026-154252:
Legacy PKINIT requests of the Heimdal KDC can be redirected to another
service

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/89f5a3a33e2e17ec434808313f87f95fae341cba

with the same exceptions as seen with the bump to 4.24.7:
https://patchwork.buildroot.org/project/buildroot/patch/20260910203818.2550925-1-bernd@kuhls.net/

 package/samba4/samba4.hash | 4 ++--
 package/samba4/samba4.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/samba4/samba4.hash b/package/samba4/samba4.hash
index 5b75a89a16..69e1ac1c54 100644
--- a/package/samba4/samba4.hash
+++ b/package/samba4/samba4.hash
@@ -1,4 +1,4 @@
 # Locally calculated after checking pgp signature
-# https://download.samba.org/pub/samba/stable/samba-4.25.3.tar.asc
-sha256  c16093f019b82c36b18e261d7719e6ccb3a9cbe4c86da3c94f2474f7629f0f34  samba-4.25.3.tar.gz
+# https://download.samba.org/pub/samba/stable/samba-4.25.4.tar.asc
+sha256  1a9e4545100e412e5404879689e07be8d9ded2b9675745984dbe115ec3e61355  samba-4.25.4.tar.gz
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  COPYING
diff --git a/package/samba4/samba4.mk b/package/samba4/samba4.mk
index 16fb477766..88f7bdd56c 100644
--- a/package/samba4/samba4.mk
+++ b/package/samba4/samba4.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-SAMBA4_VERSION = 4.25.3
+SAMBA4_VERSION = 4.25.4
 SAMBA4_SITE = https://download.samba.org/pub/samba/stable
 SAMBA4_SOURCE = samba-$(SAMBA4_VERSION).tar.gz
 SAMBA4_INSTALL_STAGING = YES
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
