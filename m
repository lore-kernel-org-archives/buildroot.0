Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35D2606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 01:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n179Xr7z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B3A4240B2A;
	Thu, 24 Dec 2026 01:14:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WXNO2zmDNfDS; Thu, 24 Dec 2026 01:14:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9F7CD4052E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798074891;
	b=Tg4FpRkWQKSERKZxnGDla2UCDUv/mJwzbAsZFZbP++LQ8WcyVr7VAuZ56d4t7+M3pajI
	 mr7TfYn00QOQHUU2iQ37XYmh6ttKTWLWOVjr9MPYgeKuzQLZgnWWoPRcf9Jfklxv8bwGj
	 ZksD1kLhZZn+L/wgpvSpMXlG/k8E1+xRbWXSYRYAGYodqEqcaFksy2D3QrNv4+LFF1hDZ
	 wM8mxYqzo58da1j7ovuSYD/w3a2nibb7N7pFsRBOY9tPcbNcTupr54QuxfUHxxNl3XOC6
	 DscDCpNovWEHTkhN+g9d1httEniWC7lnR64lPwpJyQe3+fGh5pmHF+3sdsieEe8MrJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074891;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=FF2hvM5jZI/ZyhZg/vicmnfPe7QgonCu+2/fXFJAAcs=;
	b=jmM7hzmqmRP6sQEkhHyb8AWsLL+nr/3Qfg/Mcx/Zw8zogVlFodrcj96QvNE6susBrHCQ
	 /PI47Nfno0KoFigsETK6MQc5umEsvce7SMbZLKbNJs2G8eJraFS4xHGiStSD2YAr6mlZP
	 604GpiYcTzNRXve0GVCOJELbmhoL1OxDVh1/jQnIhOAdu5mAkpn8Zz+bYIEKly9vMtyBv
	 HnfiUWRKvWI+77T8dwUAAKuvfHpcrbUGM70Q2BL+OL2b2MwQ2wdMB9eHXIZnMsFLgR793
	 ORJ9gs/QQ0pKWijlsyEIwoMxMPby0selBtcf2Bckn18rH4DF1yrretdLcUb6ud9ubWw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798074891;
	bh=FF2hvM5jZI/ZyhZg/vicmnfPe7QgonCu+2/fXFJAAcs=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n179Xr7z97zJUXUCFFwH30l3zwGTI4pZA1phWRd7vurlzc750EOkwpOdlpplNPKdn
	 NoxiE0a8RJUhWzeun1JKEfS/xbO1d70qLPPd5wixqOxhCYzHHWMnybMMG2My2nNEm6
	 6gBwT+bnqFzmmknhk3TWstAKQG0eoWqYRa+bcFcm3iiTOdBmDFeV7KEfjEpPI6PkW4
	 MyWZbmgCdEh0IFDEh1uz+w1ZhGpjBjJldjtkysAJMqvUd4Qi13QMPQTwSFciW4Ogmn
	 gzbT0vAoQ4lmzIBDyFBlNpLvjP92SJ469jsloEtUw058qRdenJ+ED6ikw4x1DOXP6D
	 FdxQMhMYhUD+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F7CD4052E;
	Thu, 24 Dec 2026 01:14:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E385E2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 01:14:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D56A360B51
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 01:14:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EwxPqHv45jHQ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 01:14:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A01B060671
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A01B060671
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 01:14:47 +0000 (UTC)
Received: from bubutux.fritz.box (i59F7ACBF.versanet.de [89.247.172.191])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id F39B72C855C4;
 Thu, 24 Dec 2026 02:14:44 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 24 Dec 2026 02:14:26 +0100
Message-ID: <20261224011427.628204-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223114408.2525799-1-giulio.benetti@benettiengineering.com>
References: <20261223114408.2525799-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-grpcio-reflection: fix build
 without host-python-wheel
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 12:44, Giulio Benetti wrote:
> Since host-python-setuptools stopped pulling in host-python-wheel,
> grpcio-reflection fails to build unless another package has already
> installed wheel.
>
> Drop wheel from the build requirements in pyproject.toml. Setuptools
> has provided bdist_wheel since 70.1.0, and grpcio-reflection already
> requires setuptools >= 77.0.1.
>
> Fixes:
> https://autobuild.buildroot.org/results/ef3d419b03b8ef542da5123385cdd04220008ac5
>
> Fixes: 13b242fdaf77 ("package/python-setuptools: remove obsolete wheel dependency")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
