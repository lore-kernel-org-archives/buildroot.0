Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B9B606A339
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 17:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=R+X+Cs/Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE93F410A4;
	Fri, 18 Dec 2026 17:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gZQ0j_u4ZbSx; Fri, 18 Dec 2026 17:17:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0EA5441051
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797614243;
	b=k80Y64qXebpA2LUFfu/OOrI/oiBFQPuWT1kHilJ1IvicnK/UNXC6mso3A6nilHp7E7aV
	 HjRtfoLtgOX+LUxweIzw5oAT0/LhgPaLQ0iRyNmxwpcxr1PlyVRLyo3IGPnpYKtzyc3hd
	 bu7oOmbC4Fh9amknMWpCnjcwu2g9eL2Ody2ZGjdvSSpsXZd/dcdP9RcRvOUkcwp7im3hb
	 yhhZkms6jfISvOqZZ5z28VKSo/z7ekEEvWVhT4O+pHr2beCpa9lvOKKzajQxV+Hmdnug2
	 PJIZ+4N395hKqDDHp38usiYojN0SVcQ/2hw+2RkalIgL1ST7WfRQpLsR5SVIz9HWpHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797614243;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1VUAPjj2e/zC7GPg/OytT4AKHlG2XhFhMXFOKfcNkEc=;
	b=O3wy4e64OhJALm89EMLoLZGkzP4EtV6uhVfsirzZ3EWKUxmoqF3rwWuOLpld9u4fpVsd
	 57Eqn6d8iEAsjp1jY+2JTAa1PtkF1EFmgk7Wg3NOqIs/GcNDLeQLWjwud6Q6qt6TCmVR+
	 TeGth3HAmC4pSPiG4Iag0mwfg4JoLt1KjI3q+3N23Tc9KD0uy2fGFzHd1jn+3IIvHvgw1
	 o++B8/D/Sw0t+RH3m1FfO5Wym994rCHbMoTXV8CTEw2ntzoamHQHhsh/rdvz9vvQEkPTK
	 hS3LcnBFZm80Z/0BeIT9FSa+SSwB89biJGYdznSgKaEoTJzcobRItlxQIchwv+ZyHTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797614243;
	bh=1VUAPjj2e/zC7GPg/OytT4AKHlG2XhFhMXFOKfcNkEc=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=R+X+Cs/YUHmfYOW64+TrfM96TwuXe/pTZd/Nv9XSIwaJITKVQwU3xu8DlznbqIxi8
	 3CTffPBI1Wg8JvKrQ3V4HiiWXKbqRAk2VkPfE0r1CKRrFBPTiSemVhzqJNghxde97T
	 okzhDvFftZJ0hcQWxmufGB7gd/L3/7544DRYTfgFt/EXFjWBvyBMZMZF3W9j9o8rqK
	 UEvobzoxU5iRle1/wk3qmFO1aC9AVvxe/L7pDjVn/iKdi/DQLt+oLHqrhalk55v55g
	 nUntw904j06iYZjwd4hcXSe3WqetFlAWjG8P2gDFmkpY4nqcc232Lfr4VkTomhx/ti
	 mT3EIiSKnfVGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0EA5441051;
	Fri, 18 Dec 2026 17:17:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E056B364
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:17:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C69F241051
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:17:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9uKAzwEW4xot for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 17:17:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D22364104C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D22364104C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:17:19 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 83BB62C852EA;
 Fri, 18 Dec 2026 18:17:17 +0100 (CET)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Date: Fri, 18 Dec 2026 18:17:12 +0100
Message-ID: <20261218171714.111477-2-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215155757.737658-2-buildroot@heine.tech>
References: <20261215155757.737658-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/6] package/boost: drop Test dependency on
 Timer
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

On 12/15/26 16:57, Michael Nosthoff wrote:
> Since 1.70.0 Boost.Test no longer builds or links the compiled Timer
> library.
>
> See:
> https://www.boost.org/releases/1.70.0/
>
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
