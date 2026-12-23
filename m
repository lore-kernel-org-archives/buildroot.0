Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB23B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 08:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=El2GVre4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OoQBNf1u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 812AF40B86;
	Wed, 23 Dec 2026 08:56:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qIzfs0pPlbwO; Wed, 23 Dec 2026 08:56:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3508B40B71
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798016208;
	b=gTpS6dNPU/0avJToJIun48jkLg6cYe26qliP2ZJJz4Xt2D+ckznwZW35A7dp25THxjfW
	 eTduAQ9RdxuMl41mn5s4mIeLTJUSn2imsC4ECxBbl2tFUXBNI1PmQ4CkjPzsvSw/NDQqR
	 YSOZ1p+RLyDybNn1BCVfOMeaau5qmxJlxjZ4f3nziH3LZz9VNUDolEOZt0CghC/1gF8EG
	 Yhpcc9WPig+X7bFJPvjxPHIJb/cKR9vvFf7AQihZOStA0IaUv3W1ymH4ctAUph4DnjCn/
	 UtAxFUGjJVVTuxLO0VzP48J+C51K3LVPwufc/yfj/R1DYPHA91z2lgY13tSdFliVajw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798016208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=U1A8879ABGPW+rnEUBL83hpYrBFNa5zrOxIXjLnkPJM=;
	b=ZDpmiWEcWJgNzZHlU/QlrCxLEKGcVBQDKgZsztog5v4Mxj/nGpzhg0FQsjvoYAMDOD9M
	 ulH/LEbzdZjREDH5Pun7WqqVXnYLQ2vMIIjv4pzS2pRdS27Ae24lO+HO0ko0A9ybYbn7t
	 w2ywmHQWBWiMkvL/9Lwikp06p8XUHnOXkZzIFQ3sMcoYMOtSRXUnhV605eW9NQCL+Uef0
	 vWLT4SHDQMN6wCASAYIYqk55NdSw+8KzUpbVaYVhW5tWp4RYiqpLS+D/p7nRqkyreTeU8
	 4/YsFoA21QFiCryMEOokUcmshShj45u8qDj9h6fIVkVNVPGXSXWQ4LAubMinAHGMxCA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798016208;
	bh=U1A8879ABGPW+rnEUBL83hpYrBFNa5zrOxIXjLnkPJM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=El2GVre4tQPnFOpK8gvwhqd+t1/jcwaiCpfOeW2WCPIk3BXsY9lmZDDU6HX4+lWMM
	 Rrnd/sR4/Ya8JUn+3/WVqEDK1ae7ouXjacEa2Hacs8JI5kKGkcK4Q+1B5wJdI/h7vE
	 +tLr0zJ28AUMbRPRVfhIPPfDNb2oWq0VYL0YW4rgG0EIhhJj4bsBTXSt44wFIvrvus
	 pFkpNwqFQZPb/jrnIiqGwQiNg+uovfnDdK/v025JrwVXLuI6HuOcmAGKj9fzt3Ugyo
	 fZ+X060/++K8/cxpZd6b6a0xwxfCbzgqmN36M8zgP0jbOM+/ozhsKgSYHU0EH/5wLt
	 jd+kOWp1vGBdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3508B40B71;
	Wed, 23 Dec 2026 08:56:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D76072F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD80460A9A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZGN5llSo3PeY for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 08:56:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D4CC26070D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OoQBNf1u
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D4CC26070D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:56:42 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gI9Kx4Xd46VShgI9Kxh8uA; Wed, 23 Dec 2026 09:56:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798016202; bh=59DSHGUDnZD/ckvYKHXgCYV4B0EjcUfVALwblOhL7/M=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OoQBNf1uzOIh4mI3+nMaD/U6RCmmGeAe7mivV/5JXHHLbYhoTa9hXQUrAMR2ilYPD
 bwxtJ3ruKOLIalwZ/IYVY00zrRa4dgVDr8nGJRBpQx63hrX+qkRxDV7Xy7gNXiSh18
 uOgdUE1W1VWNDtw2S7OCL5suTmw0kCu9dZWA+3pKTZ+GUFY7l9GbaRduVVjaeaNsIJ
 LC2Ks4Z7XL+PlvLjniw06dYxcA8anAmR/zof46cnxD44gTgJUp60mfR+EidJa09JlC
 6lUDPZEysSlBjAHEYs9f+A/iegawpdhPqhk0f4byH74y0SPvf/prkY71XRowFZwqDV
 5pRUcdW+52vvQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: j@j-ernberg.se
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 09:56:42 +0100
Message-ID: <179801602341.3730859.15543447995001839962@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260614155328.304282-9-j@j-ernberg.se>
References: <20260614155328.304282-1-j@j-ernberg.se>
 <20260614155328.304282-9-j@j-ernberg.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCrljdVpGyR+reUOcrXCFmG3GR4QF+9ZMB+YBP65tKLOosBhtkRzbymwFP1m2yDo6Dg3SsxrdSokgCXwCFQSpU4HUXY2gJCTY83jciGPb7lehvDHoZum
 6e4ZLcBc8DgN5CGgtY28esgLBa6BAZsodixXh5lo6rDpQyUgZIT31s/4npJTfg038Ux6SFQYklZosk8VzB3V67wsTexoBOvmEMbyzqzFtZo0p4arBD0Qq+P7
 2a031LX4xw2922n4xzFyjQ==
Subject: Re: [Buildroot] [PATCH v2 8/8] package/python-html5lib: Drop the
 package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi John,

> +config BR2_PACKAGE_PYTHON_HTML5LIB
> +	bool "python-html5lib removed"
> +	select BR2_LEGACY
> +	help
> +	  Upstream is no longer maintained, and the package does not
> +	  build with setuptools >= 82.

The legacy and package menu hunks need rebasing. I put the entry under
the 2027.02 legacy heading on master. With the old option set,
olddefconfig selected BR2_LEGACY and the next make invocation stopped in
Makefile.legacy as expected. I found no remaining in-tree package
selecting python-html5lib.

> The package will no longer build with setuptools >= 82. [3]

Master now ships setuptools 84.2.1. Could you include the actual build
error in the commit log as well as the autobuilder link, so the reason
for removal is still clear if the log expires?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
