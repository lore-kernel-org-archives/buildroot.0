Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D18606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ey4ypu76;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZWzXLPgR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39FD860AD4;
	Tue, 22 Dec 2026 18:38:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R_5Iwq3UK881; Tue, 22 Dec 2026 18:38:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5D58560AD6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964731;
	b=fyoQBShF6h9g4SMemq6Usyhte3+DEOzBQUjqdLM2h2Ve+8kWH8cQRoWSXLGSErqiw8ls
	 ptzdu60dzz7bVPS/wD4vUcQcCWxN4vmHOWmCe76fYSxd69Rc5Mu1OF3RgSSyQYAevcYOk
	 TblBmv1t2uRWUpoJPB2Bh2EDAxujSvupGuuNtbhdEDTSXobgMz21Mv9Rmtorr/Mi7CGRY
	 /V+bj30c4ZWH6jEfcef/tW2ryhqS0Dk3OTp2aK2FjLS62Ss1hk1sRvFSLdQY8cH2xVSoD
	 q5Ay60v3O89ZOQjO3h3qaWi3R63SJGZnzZ4M18+/Tgpx9918++c4dA1OCLwq0AXDZEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964731;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5Uun7WCZGISErLKfKEpD+BfPAz7t3bxmdlC5siKPack=;
	b=Yn4MsHgBueKSsp5h3xbxw/TvxGHPXV1ti4rjQiC09Mlz/gh9eL+Q2jYo+Ww3TsEw3nFe
	 MscrbZis7Z8jNGN0RUSP+ZR/CG3jx0y4+W2eLyK+Oz/5iMiU1C6SMrBvZCExuhZpMqj/r
	 1tqJRk7N8MT7JOEDrVmDq6P8K1PofhTkceHgmbtBr1hhrI3v8E6gfi0VHZWSQ4ZFfjMYf
	 aGXSRgYk1ILvb10tZYbiNLMJvP65UWyqY5JMdwzmrLG95pLKSVEEmmsoChZbswAq5Vp7g
	 tQCdInYOUM70XYu59juxVXbh295DZm8VNIlkVQPZHgxgaLenmRAf13BcVrn5In6841A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964731;
	bh=5Uun7WCZGISErLKfKEpD+BfPAz7t3bxmdlC5siKPack=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ey4ypu76WABBuFf8IHFQNdiUIAwkbn373UAA/uoaUIz5kywX8lNR9AO6CEZ45rGAG
	 yr4bOUETWPYHSTHpJgEVCQwLoll3BaTtFPMUayMsjMNHygb0G/uTVORp1SkyLxYiYr
	 rLLwJiKsRgAi97ryaAiTjvFezfWL18n6Z9Nmq1jfna+FzL+0GYrYlU8ggLSdE4UK2c
	 xe6gULy06FCkRdOUgDhtVhSDCTOXR3r8AtyloKpKE5uan21rheCoaNDnhr6TiGkhcz
	 fd0lbmIIfwfDFmCWkTduPnsWXOC5N5AoBU4HApWjGcsFMb6962vLIzmXeXV3dRbTxQ
	 Lm0LYFbg7XcNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D58560AD6;
	Tue, 22 Dec 2026 18:38:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BFA5535E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B1B9280E9C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C_4DhGgwyYHU for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3F598806A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ZWzXLPgR
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3F598806A4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:47 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4l4xAVo083fQg4l4xTX8G; Tue, 22 Dec 2026 19:38:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964726; bh=YVot1Q/Zp23J5G9J8o0Fs6d2yzzCZxRrvNEmOZSH7K0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ZWzXLPgRLKp4N6WtOsVjTf81Ly4SQ6t0dtIA5QKmqn8sAdwMOV9EyKdMiZ+3Nrsen
 wDV6wR5c3WVrAI5sO0DPEtW5y+nWeMq/qFsI2kdHh6kieBWTzTOxiXttVgDYIys6c8
 sS0YQorvwL6oGjDnwkDPfyfl4RMKqFYaRFkyROBQaAFifMD5pB5uWTd3OvvJD9YnpF
 PflDq/++jxBGiYxbYNCpYu3sX7jp7w7hG99lB1VHDFfwdanTlp1VPJD0IKf+GmzfzC
 QMzYk9MDiBLaZqOb0jutzfEvdHYLI8PpB+YsbsRd79vdd8p8x07n3R3Tmmaqqd/IGL
 cZPOXDEjb2gUA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:46 +0100
Message-ID: <179796467231.2252777.11040543942358908263@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260404114315.206532-1-chakrabortyshubham66@gmail.com>
References: <20260404114315.206532-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD0aAQWrApMrOVe/HKlHD7uhFo9XgoL86TN4k1benlFLFEnr9O7noNfEgBIyAAKB7glJuAbO8r4hi3+NZ7ZXk5TN7Om3DNPKNPa1Zy3hvT2f1VVBT6D9
 dkZYe/IpUY6KBYKqGG7A4/lIeiC1g/D66F1FnGllRGuVMNqF5D7kHsuuWqD2inrl4X8WXggY88/8XMeffR1KIMtUEXozGSFNvbz7Kgy+ZLlrCWP/yihKqwe0
 11ZUOxV88SOYWbAvAsYOPiemxJvIrxGl6iJAEzXgn/8=
Subject: Re: [Buildroot] [PATCH] package/whisper-cpp: new package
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> +WHISPER_CPP_SOURCE = whisper.cpp-$(WHISPER_CPP_VERSION).tar.gz
> +WHISPER_CPP_SITE = https://github.com/ggml-org/whisper.cpp/archive/refs/tags

The generated URL ends in /archive/refs/tags/whisper.cpp-v1.7.4.tar.gz.
GitHub treats the filename as the tag and returns HTTP 404.

I kept your _SOURCE and used the equivalent of the following site
instead.

WHISPER_CPP_SITE = $(call
github,ggml-org,whisper.cpp,$(WHISPER_CPP_VERSION))

The archive and license hashes match. With that site override, the ARMv7
glibc build passed and installed whisper-cli, whisper-server and
whisper-bench. Could you use the helper in v2 and rebase your DEVELOPERS
entry?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
