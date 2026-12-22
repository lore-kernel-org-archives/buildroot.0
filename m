Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4AB606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T6PrVjKP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=H0fT+Dgo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07C0E80EF4;
	Tue, 22 Dec 2026 18:38:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E-rAIHUtgwj9; Tue, 22 Dec 2026 18:38:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27BF480E76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964730;
	b=MZ+kpKk0u6MRfLc6Ppk3qsecaWxyyQJ/0HvncX4hOZevofQZ6VQghmG/GZy/7tokbd4b
	 bBPFGBzTwd5jwTkM2v2w+ad9cFOQ1yHIbgiHj8YyOKmsQveGdtu9tBZic8g+w+fU347Mb
	 y/YBaweeibiBsLZdqg1FGzHmXpiNHZVNjOV3+l2mS1p7vCUs2gmpqU+p4nTr9OEtl6CwL
	 CQNTf6kKf5h4ubG2ePCH4SfEi+PMqEUCjNnwTGjZUflIyQDPQAXbKFNIWsahFX3wLhP4p
	 D4hY5v6sJmRSVR1yfyYaEs1EggepdxoH6+0d0P+nsPdrafEyvU5uMGcx/QAYQJYXOyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964730;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=EhOCSxL8mxdUC5e+UAbgudcUby01Y0gcBteTLRv+0Ic=;
	b=XqxUReewaIQN9YME7YqXGWG3fwbAbahOuFCaHaUb0fF2j4dM9b7rJLCJfRLi3QuEJEdC
	 sf5qadoLJ32mfNy0iG3RQnXC8Qo2s2bfO2ZH/bPDD5w4iMyK8wfPh/FckqIdjT3lRhMS+
	 Y0AHKIFD0yMY74e8MNdPfYeFO0ee9apnqjMHlv7b/y1kscT5I/+uTTfU8Duz3sBEAzrIk
	 2XtQPKtCEG+O8qvaozrSHD4nbY5uJYIpt3vEGJuramedTxlBRgDrU3/prUtvlRbtlfInM
	 XxMsFy6Enyx7WsL3txNstFPNqw1oRdGX+S+27qlCBEeE7eJG89RTroU1tZhUTtqoC5g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964730;
	bh=EhOCSxL8mxdUC5e+UAbgudcUby01Y0gcBteTLRv+0Ic=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T6PrVjKPvkOWLLNOs5zEfbbFbfWty1fJNIRI9pPJ8tvFoRYCq3bxGneuEOVQ+XVjB
	 KQJESml3jcSXYZbz260tLZkyV0vhadQmbrQIJNQeFzIn2kzptmprafBbCKwtUj+9Ik
	 4bKLwwnvZHOCwJkJreWLDmXoOS7WtySoeUQLtxW9VdCAoiF+GFVTNBewFVYywkQJ7C
	 OPiZ/OoeHclWuJy6VKV0WxRkOQzML23Fnf3bHqFVn2W2FFg+BhqhD4ONddMENXxqHl
	 TVKTqrAU8+Yjc6MBvbJFEr8wHYTOfCKBQmdv5DQ+87gzTVe9ClXwte52QgfNiTGiTd
	 XRPPiC1/SyekQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27BF480E76;
	Tue, 22 Dec 2026 18:38:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B33D35E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8825340198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HodQ5EYDbYYm for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8DB4540098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=H0fT+Dgo
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8DB4540098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:47 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4l5xAVoE83fQg4l5xTX8N; Tue, 22 Dec 2026 19:38:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964727; bh=6AjtolJuNXzZekAmScSxPO2MRTxWgzfdt9e48hh4WnI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=H0fT+DgoQs0TKC5GOl8k11hgMoJhDZ4eAahzJrpDqSGWExR2ddeuR3PmeYyIv7QKO
 br9XnFjXoIBgG1yGfgR5CBSKe+wyqjBitbdUOAWR9l6bHvn6HfbN8wqtD3VJpeEwfB
 PCWeblZWa3U9cfekHgvo8LM8A4Ur3kD29N+vHNtbhNT+q1ma2k342qLjhzGrR+J4Ps
 Mydk1MmLWn/2bWqBIzloCDcIJYHIhWXjMSJKqbQtZjJfA1cKpStua0wZD2O6EB0HBr
 EbE36sCxOLa95nXXsH/G/+1cSQAe/tQ8B1fHi8TR4hjEhtFqV9vKLYA51Axyv8cu3C
 SHiWk8EBShqeQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: mooz@blockos.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:46 +0100
Message-ID: <179796467233.2252777.15519219987846550301@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260408100528.468929-1-mooz@blockos.org>
References: <20260408100528.468929-1-mooz@blockos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHSzP90L/nC5PloMMfyqx0cYX/S4+bHyxyWcg2Xn36fzrgmBGmFqLBJ138xK31QS2B0SiHzL6aPays/Ig2kmqjo5ai3Sn4iUTPyn7+wMlj37mR6aiITd
 QzGwD6yx+T6Fif33+rzCBuok69CPwZlD28qlXiuO0958hSc0FWuU/bj47YHbWhGXzuc9K2jCY86dqmhYDo1nqQ7fLxW+CggVvuT55EkShSxf3xt3sF7zkHVI
 BLcblSp3IIPpgb62VmNR0A==
Subject: Re: [Buildroot] [PATCH 1/2] package/rwmem: add python module.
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

Hi Vincent,

> +config BR2_PACKAGE_RWMEM_PYTHON
> +	bool "python tools"
> +	depends on BR2_PACKAGE_RWMEM

I ran the test from 2/2 on ARMv7 under QEMU. The Python I2C and mmap
checks both passed. This is already sourced inside if BR2_PACKAGE_RWMEM,
so the extra dependency on rwmem is redundant. How about naming the
prompt "Python bindings" to distinguish it from the CLI?

> +RWMEM_PYTHON_LICENSE = $(RWMEM_LICENSE)
> +RWMEM_PYTHON_LICENSE_FILES = $(RWMEM_LICENSE_FILES)

The tarball contains a GPL-2.0 LICENSE, but pyproject.toml classifies
the Python package as LGPLv3 and refers to a missing LICENSE.md. Could
you clarify that mismatch with upstream before inheriting the CLI
license?

> +RWMEM_PYTHON_INSTALL_STAGING = YES

Is anything consuming these pure Python modules from staging? I would
drop this unless a build-time consumer needs them.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
