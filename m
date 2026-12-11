Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86022606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 14:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UvE1kI8n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EE5740EF8;
	Fri, 11 Dec 2026 14:18:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UbTqsRTzm-9G; Fri, 11 Dec 2026 14:18:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E19A540F53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796998646;
	b=FOU3fUAuuxGmlUwxe/D3qf6X4cRPe35fGBv25Pok4rp/NrNn3mUyk0jzejTaRbUF2Gef
	 NO03SCdkMewF5oJF8y1YbtdRzERF2/+9pDgLW3+CKgpl+3eQDy2uVjoNlix3CJmuYLajO
	 DGg2HvXPYGSa00kc1HtqsLgd+UPNgusxTFit5+S76XU/QSWVn/m9krUhusKZHJ9OkuHku
	 62g0vZs0dbEsLpW3gOJnXnnJCA8aQSnNzJ+P5YlFf1kahj620PABdFs4ezXG6axhzu7LF
	 t8tmMAbIebvmm++fWSbuzIOwl+3dFlEnUbmKW7duvBUr+zv1ANKSiwLoPGVZKdOwDsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5kAFr09/KB7nL5WGZy9kaD4bNR8dPl7zlVr9gJq5zvI=;
	b=EGvqWGpCwKdo7eWyaFQ2fhgtNtsUfxvrU17iLSbcjayBy1Vpyy7SYSgRQOoyYvlttnPV
	 Khs1otf/G4miuZ11VASQVQqPJb0F75kvCZSOnRhpqFbGxR0GsLurqjTe+/2MOdof+Nd4J
	 Z5cGtW0gU6U+5FvxjYqW77mKJgZShs+KvWVSM+VWt+cH/cJB+VqTDX4CitQjZT0aV2WsB
	 J/gHOXXxXhTqCvD6sXNaipAdo3xPSkDpYneuI1Gwl6Lgn5uL5oWHJFERaz3NprUAAKtj7
	 p8jQiLirQL4yIsz/K8fh4uXVlk7ZA9nM/Grt/wlYQ4UJu4FvpYWp1abZStar2p1whng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796998646;
	bh=5kAFr09/KB7nL5WGZy9kaD4bNR8dPl7zlVr9gJq5zvI=;
	h=Date:From:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UvE1kI8nJOXqtlLprKbDAYhSFVuSU8uSnesIW8vvpDnjIXssbYjq4r6yeHCfDU6Ul
	 ea3+JbI6OaE1e5YX8kLtIYZO9EVMNvj6/JYnDBYKVH3TqJhIlPPDsZSX5nvjlmYENJ
	 23WZ/nX0TX/2Ofrje8lN/gPiueZ6rXntKzRBuor2haQ66IBOKJEfC5ywJOpz9xCjsB
	 derYXzRxle+mrJWg0xVf2o8JlpGsmhU0FMShTg5ygFMJmiC4EIe1FkyHVEYMwGuSjp
	 200LRSiSArQ9uAvxSiT+wgV0tsqShkt4SkExLFBas3niI06T5K/Xnoe2fPrxo1krza
	 DE7b70Exk59nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E19A540F53;
	Fri, 11 Dec 2026 14:17:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F6A3325
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 14:17:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 05BE260AE3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 14:17:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xkLb2G0Wm_G3 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 14:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB69860DF5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::10"
Received-SPF: Softfail (mailfrom) identity=mailfrom;
 client-ip=2a01:e0c:1:1599::10; helo=smtp1-g21.free.fr;
 envelope-from=ignacy.gawedzki@green-communications.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=green-communications.fr
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CB69860DF5
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 14:17:08 +0000 (UTC)
Received: from mail.qult.net (unknown [IPv6:2a01:e34:ec12:1270::2])
 by smtp1-g21.free.fr (Postfix) with ESMTPS id D5682B0053D
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 15:17:05 +0100 (CET)
Received: from zenon.in.qult.net ([192.168.64.1] helo=zenon.qult.net)
 by mail.qult.net with esmtp (Exim 4.97)
 (envelope-from <ignacy.gawedzki@green-communications.fr>)
 id 1xc1Qn-00000000RKE-0D2s for buildroot@buildroot.org;
 Fri, 11 Dec 2026 15:17:05 +0100
Received: from ig by zenon.qult.net with local (Exim 4.99.1)
 (envelope-from <ignacy.gawedzki@green-communications.fr>)
 id 1xc1Qn-00000006OWh-0DFv for buildroot@buildroot.org;
 Fri, 11 Dec 2026 15:17:05 +0100
Date: Fri, 11 Dec 2026 15:17:05 +0100
From: Ignacy =?utf-8?B?R2F3xJlkemtp?= <ignacy.gawedzki@green-communications.fr>
To: buildroot@buildroot.org
Message-ID: <axwE4a2eTLybT3Pt@zenon.in.qult.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH] Makefile: fix setting of SOURCE_DATE_EPOCH with
 git.
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_SOFTFAIL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since 56cc6fa2c71eff27efcb66d60f254da04439ac18, GIT is no longer
defined globally after including package/pkg-download.mk.  Therefore,
when BR2_REPRODUCIBLE=3Dy, the command used to set BR2_VERSION_GIT_EPOCH
fails and SOURCE_DATE_EPOCH always falls back to BR2_VERSION_EPOCH.

A working solution is to use $(call qstrip,$(BR2_GIT)) explicitly
instead.

Signed-off-by: Ignacy Gaw=EAdzki <ignacy.gawedzki@green-communications.fr>
---
 Makefile | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Makefile b/Makefile
index 42ac31f07c..1eaea2d4bc 100644
--- a/Makefile
+++ b/Makefile
@@ -529,7 +529,9 @@ ifeq ($(BR2_REPRODUCIBLE),y)
 # If SOURCE_DATE_EPOCH has not been set then use the commit date, or the l=
ast
 # release date if the source tree is not within a Git repository.
 # See: https://reproducible-builds.org/specs/source-date-epoch/
-BR2_VERSION_GIT_EPOCH :=3D $(shell $(GIT) log -1 --format=3D%at 2> /dev/nu=
ll)
+ifneq ($(call qstrip,$(BR2_GIT)),)
+BR2_VERSION_GIT_EPOCH :=3D $(shell $(call qstrip,$(BR2_GIT)) log -1 --form=
at=3D%at 2> /dev/null)
+endif
 export SOURCE_DATE_EPOCH ?=3D $(or $(BR2_VERSION_GIT_EPOCH),$(BR2_VERSION_=
EPOCH))
 endif
 =

-- =

2.53.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
