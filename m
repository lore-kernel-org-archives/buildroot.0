Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B481606A332
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cGUHPMSC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C943821A3;
	Sat, 19 Dec 2026 15:55:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gkL6xgEWV5nw; Sat, 19 Dec 2026 15:55:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1D6B88215D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797695702;
	b=R1b+dhTVwVJFHMbCUGb3EbtG+UNWZCIBK1AC0ebhBEe2sWlICA98h4lQxoH98GZZAntX
	 76PWa6UfsUyWLmCIU69Nu45b/5RVjD267ilzuYtSoV0d55UwrxMkP6NslrpddASaAO5I6
	 92+EjS4fwqDSJk7kwdN2SNgw7E/VOdB78QAKfFG1f+9CpHckk58WAgweBHcYLroShqP32
	 d5Z07RlRwEkCM8weUXtAbI7gLr+f9KtReCX5xJw1997LgokJdWMlsj1AKjsiCEG+PfKpd
	 YBHhfiFkZX9yCfskWapVnwQX0narmWnKKG62G9QcC406xiFk/0BsliG0z7PvT28zTYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797695702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=cE9iBzFc11oJRfT7KH4CVFM8gxt046IkebXxK7zIrMU=;
	b=oh5vUnt3yQ5BgKdSST5szXAJpmRny8T9DdQNP1DU2pUAH//E5Mj1wyU+W4qpm2/SlQLj
	 djjc4T3a820BkA1pWYJC2EP6HAo7GyUaKFP7TeARg5B0OiSTieQGxuXCduNNmIM0fi73j
	 xaSmjTTXaUX0NdhsA9BYH3FtYgDoXWhDQ9tcCD+cxzp9PaXpRijdwSsoTMOXHbJfBFuKP
	 siP1/box6CuX0CQ8xjRxuLB/2s+Bn3Ud+8+HfJ6hq+Jxq5/kPNNJuscXZAcnMchutlHCD
	 P2xRBmpeBrBiA+QGr3JKMDwYkxhMKi+GfsWHdMXO+pxCV0mqnGZlX2Kfp7KZd7gzpAQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797695702;
	bh=cE9iBzFc11oJRfT7KH4CVFM8gxt046IkebXxK7zIrMU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cGUHPMSC/ATN8ufKm86/40u6YdgG6vtlwN51aWAq4+MUm+7ak+1iF9lSywKhxfwIX
	 hnCGs7+8b/j5TYiPHAfdUKZuWC7rSOJr1mk5evuGSBLoklIzQ6+aWeGXSp0Lswzmfd
	 NfOSnFvtSth8GBVUsFp1jTEQ1EOpdn6jkW+Q2o4f0E6/oW/fz/In04yAYeBSdwsOMN
	 szH0w9I0tBn+txFi4GJx5hBUx+BCC0k0tC1JOqwZynIziGHUMaWI8o6/3mOFl0tRja
	 j1gqJSbByh1zhU8wP7UPSlcGKdRplHdQXzh59txzr9RKqKZVyH0L9tK0jF7eN85BaC
	 LoaNVry5JoooQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D6B88215D;
	Sat, 19 Dec 2026 15:55:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EA313364
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:55:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D92CF40C56
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:55:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yMtliHJuZjNE for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:54:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EF1BB40733
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EF1BB40733
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:54:58 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A8E852C857EE;
 Sat, 19 Dec 2026 16:54:55 +0100 (CET)
To: buildroot@buildroot.org, Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Fiona Klute <fiona.klute@gmx.de>
Date: Sat, 19 Dec 2026 16:54:39 +0100
Message-ID: <20261219155440.159549-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219145304.186538-1-andrea.ricchi@amarulasolutions.com>
References: <20261219145304.186538-1-andrea.ricchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-shellingham: drop
 host-python-wheel dependency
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 15:53, Andrea Ricchi wrote:
> Commit f0891ecc86ef ("package/python-shellingham: add dependency on
> host-python-wheel") fixed the build by depending on host-python-wheel,
> after commit 13b242fdaf77 ("package/python-setuptools: remove obsolete
> wheel dependency") stopped pulling it in.
>
> shellingham does not use wheel, though. It only lists it in the
> build-system requirements of its pyproject.toml, which are checked
> because the build runs without isolation, and setuptools >= 70.1
> builds wheels on its own. The dependency therefore builds
> host-python-wheel just to satisfy that check.
>
> Add a patch, submitted upstream, that drops wheel from these
> requirements, and remove the dependency from both the target and the
> host variant, as done for other packages.
>
> Suggested-by: Marcus Hoffmann <buildroot@bubu1.eu>
> Signed-off-by: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
