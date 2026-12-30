Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B27606A688
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EhoUkLft
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3B3C404F5;
	Wed, 30 Dec 2026 10:24:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U1n6WBwoyUcP; Wed, 30 Dec 2026 10:24:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C716340518
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626265;
	b=GynQOB6DGE1CXk301CUIDukIKwyhcxBVT5wA/IhC1oMD4fIF6zXgS3j19X1xq7svifl4
	 Eor7LFL52YdOMS+Vqem3wBwdnNEkkBeSmu+4XcX/Py92GNGiYLlddGqbKc5A6AAqVI/ra
	 0HDaOc64CCdVO3CiPQR+XHfHPmECEOnx81ubG9yOVncMyDyan3/HTwygvaZ+dxPWr3tWo
	 qSEQCtEzEJHADE1gGshdLByWwP+HAnWxwsHMcsT/tp9FsucHjdvFsBjSf2D+jxwkm283L
	 ebl3kMedBeHc4Ud8sXCQKxYmo2AtcXFXmi/dsR0X77oPG80O9AMcb0UEiP+hSq2Nr6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626265;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3mjoMcK1jnfX36Hf6m1K5XiaIdjYULDThlRPh8t1hD8=;
	b=bmNaoVfu1msuvBJHq3iG1MhQpUBdDRDlOnZK8w0AsU67RvHXG1FLvZFHBTwDwHQcu3yE
	 mpp54VklVMhLU66s0GwrOrU1i6UrK+2DPAwdiZ6Nf+6UAGzH3SlfXOxw0IZE68wzAjkcZ
	 3LBk1XUSXfGeJ5TJxEa26rPwg/pvUXyabA3IrGhe3lo+rsxXAImAbaeGQLfLGXQPcccxj
	 7deVM03y0gZhrKJEe3VGvEEfMBl+fyIPBvtFbGQtebyZyMn3Txq7GcnOcvRfJO9trhtaj
	 Ta6zB+mdyvGqBBnwcMF2PsmbtQBug1ja1fnQxCNAdQTo91OHMVTUHei+9NFzKIYj1lQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798626265;
	bh=3mjoMcK1jnfX36Hf6m1K5XiaIdjYULDThlRPh8t1hD8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EhoUkLft/o5styiX6NIcIYoNvxRyqaxM21u8uo1l4PtxD39yH3qd50Vq3KpVoutbD
	 gUYfqz9rHysBgdhQ4nzyfmQtw33IEG+JUMYNQfo1PDaEElhce3g4YAtp+8EOsTMVyO
	 vJlliPmQr+XIkbuCjrBi96VDqdc75KRFb7n14h4uxvWr+6EdFiWO8YF7OaESGT+cxf
	 birQ5ueowhbmO4KrsBajFexgvea4AqbFyVboG+kG8HOnsZpdPqCc+nucM3pyqULz1C
	 uRHXf4/rdpz3fb4kn5Y11z6lI6ZmzTJA4hmaljDi5XGWU16pvXqWGN44/HzJE7K+Pb
	 sYdXJJtsT9C7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C716340518;
	Wed, 30 Dec 2026 10:24:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B6387D7
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 95C73606C6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id msxQV2HqYBKw for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:24:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BB4DC60687
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB4DC60687
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A6C4E1A1CB6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:24:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 748F3604C9;
 Wed, 30 Dec 2026 10:24:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 662F911550051; Wed, 30 Dec 2026 11:24:18 +0100 (CET)
Date: Wed, 30 Dec 2026 11:24:17 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azTbyPyA9M03LRL0@windsurf>
References: <20261230092253.2340277-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230092253.2340277-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/python-pyroute2: security bump
 to version 0.9.8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 10:22:52AM +0100, Yegor Yefremov via buildroot wrote:
> https://github.com/svinota/pyroute2/blob/0.9.8/CHANGELOG.rst
> 
> Fixes a remote code execution in the plan9 server:
> https://github.com/svinota/pyroute2/pull/1512
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Both applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
