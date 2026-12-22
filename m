Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EAF606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qVTnynzC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Z4vQicGT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B16C180F34;
	Tue, 22 Dec 2026 18:54:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8-Bmd02BKWbV; Tue, 22 Dec 2026 18:54:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B361280E9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965698;
	b=HfRwQdjtdelzahClhYVImpOB1MlahsMPJ3UKNUEHW7+s+Id1ZGgeZ7ZkF83XXu5PwLPO
	 3CXTv82dIXT9tJGKzHcAEpZbNdYwGszsPaopFaayfNepUktMI0wnxvJ2hZJapY+vB2iJB
	 EWBGZ9gBBOo448eecQyfdTPDBSmZlgpYxsK9qT8tEq5d2M2uiW7kNrR9CTsIkzV5vwPvg
	 /Dd2ZbBnKUOO6Lj+WZfyO9so061H35jcSHFAKise7G+Z4out5chRmOKGqHgmwJ2VncRiV
	 RBna+fHWFmoS2YRia3uIWLv2idrgBUyHYFTkgG1DVck4Kc173qDYhG9hd0LSs/8rfQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965698;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1T3yiPDJAZ8Bj6ylSXnO6BeoH4DC1GNCSGiXrPVzCXc=;
	b=ha/x/oBcQsBNhQVbnpaU0lAzH5q5rNdmsdxTEdg3Op4AIpgAnhberElpHYQTjxP1fJVU
	 i73gvlP0ppkzMCk0e4XAKXuucsyzqZIjoFz0XvK8sRmGJltejF+Xh19XcJ1EpBZu8b9Tx
	 eKPzo5DUp0bbQb32gGTYRcY+1Lr3ndkKviMkP+1/JPtIU3Es3sE0l7PMZKxVxnEjrmFoA
	 dYmEGo7ZpR/fstGQlIPTjzTqfxGtxzOOGM0Y6CHEFYQgB9m92KBDU3bECXJss9a6DaOiC
	 uQr/YsOPyG83fP9QBhH8yDBIplT9Ycmyi7r4F7Hhwv63vLDlKvY2ABWhasASpJyTEGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965698;
	bh=1T3yiPDJAZ8Bj6ylSXnO6BeoH4DC1GNCSGiXrPVzCXc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qVTnynzCmmJmrQ2AQGao8nhUJOtVE0udcrroY1xfNqqsgYSLV1a+4YqkdGQACX8Ad
	 IXIN2MX8P7SA7RR0iqOZ7LRWK8Khd+9dhqGqVQNNlph3AKS/ePBPIMYogJpwwIabGq
	 bcSi9N7av7Jl0SgCdHAl0c0596vEfB9e100oV7EVo3YGhyK3ahSx9JYCvrPk4KXPwe
	 LfkyxFray+mFpSeZ17TgC+FxzfBy0ilLKwyKPyRGsHPPCTMM9538A3+94JB9jDhqWD
	 7OYZo3pI7ekuFT9W7scUCG+ByGIabtcM9Nw4RSyXGal356BNG1h3UiY7BbmHbhTSkA
	 x1netdUZ+QHkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B361280E9C;
	Tue, 22 Dec 2026 18:54:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0ACCB352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 07A8D60ACC
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mtQBA3j4TKsY for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:54:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EC8B760A93
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Z4vQicGT
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EC8B760A93
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:54:53 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g50fxAelS83fQg50fxTap8; Tue, 22 Dec 2026 19:54:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965693; bh=f3fsC+uNZpoWti/+nVmZ7OJ4pWcsKoL+Li5WUEJiyd0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Z4vQicGTxHsbakhxsNRUgSMbu/hq4SWSjQZfhwrLDeu1C3yvxQK+Al+lftUABH6Zt
 oUqUiu0+uDzJM1vYN6OpvZG+OuXOJvuUaH8ytsJ8acZaZW0iwdRYGtoPvpEYOHAmy9
 dEdlesMnAxq2dzLTQqqBaOV2i14YNmUlI1U6My8RQHXqh7Xmjuj/a3dsCRdIXWLQbF
 tIr1oq8CMTU6f9wZYaPzU50TkBGXf1ZLHWj4zSP2bMQtRBf5sv9N2u0oDQuVdinNJ1
 WHp6P8FRklcZCaXwZYqqVhe/A9lJBjiuTpVUcC2jZiJ31JO2sZR8FzYS5fE5Qu0Shq
 V1twy701/ZtOA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: elmehdi.younes@smile.fr
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:54:53 +0100
Message-ID: <179796563158.3605261.17152291488906619827@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260316082455.1392636-1-elmehdi.younes@smile.fr>
References: <20260316082455.1392636-1-elmehdi.younes@smile.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfF7Pqm3KTpYHb2qq5+L5sD0C6V3MAietVMoAx9dVP30Msvq4FL6tNAFrQ5Pa8c5z5kPUwTWodK8UYua6P68BEkuUxtQokGzJLZ31PrL6dZBoFvniQwKD
 nrRBMupmYkxCFJV0N+q0lhheBwaNRivE4X0fGQms9T/tIoDeA/nX3QwqWIijkQIAUkmKgjYdqAgFCRP8Tmcw1C3I+tc01hrvElWj8VIqqo63BCzv2RWr1haX
 WoOtmfw7BO5Otw7TPAkkBVTGxC7soj1X0guv9SiPbv0=
Subject: Re: [Buildroot] [PATCH v3 1/6] package/rust-bin: add
 HOST_RUST_BIN_STD_TARBALLS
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi El Mehdi,

> +HOST_RUST_BIN_EXTRA_DOWNLOADS += $(HOST_RUST_BIN_SOURCE_TARBALL)

I applied 1/6 alone to master and checked make printvars for AArch64.
HOST_RUST_BIN_STD_TARBALLS contains the target rust-std archive, but
HOST_RUST_BIN_EXTRA_DOWNLOADS is empty. HOST_RUST_BIN_SOURCE_TARBALL is
introduced only in 2/6. A clean build will try to extract a file it
never downloaded.

Could you use $(HOST_RUST_BIN_STD_TARBALLS) here in 1/6 and append only
the source tarball in 2/6?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
