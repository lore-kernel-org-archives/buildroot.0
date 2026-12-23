Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7662B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UFN7GIeM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=YcBsRRLF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 51603810E5;
	Wed, 23 Dec 2026 22:59:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ICH0sb7MrPgL; Wed, 23 Dec 2026 22:59:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8A39A810F7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066795;
	b=G64p9WrmcoQsxAesdFmuWBK5XMuR4sEYhhqEMZy1KquJfK5NYoupGxbu/87pxFq8RXUe
	 KoAneuc84i27T5tZ4SuZnXVemthQ9PDaXwLonxMMWjfwbZPdv0VjbPVHMfANLwGUFB/Qw
	 xYkcMQonqa44TFuyyy1I/RRlhI5Gn5gYS2v7lKJ+v5Ew9DXWffiLqpQv3SCXpuOJFiBq7
	 qlGxGSnZUoOEg/s16ZRflRv/9Kotra059ug9OE8Xq5mLFPxfQYeQI0zHl+oLxis5uc0S5
	 zg6NO2WUZfv+5cZmq2Da9tf+mgGxlI6sSHL7cu6JW4QgxQyCzvArj5ADuHPBJDkEgNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066795;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=eJRLPd4ztYh8FeAqSRQHfxyH2jOEWY8SBLnulnFUzZQ=;
	b=VRKPSeyey+NCy4ulKh5wDW3QnrfZN+r0g7r7av0oQ52+ydEnr69C9gwtm3nO+ruZdH36
	 bvooFguAsMk+3ksTer/PcX5CPhxAel0zrQa99x0WV0IdKYTL6b68Dhk7FTQh10EX+l4nU
	 dCrBYSPvmBUo6/pUEL/gBdubf+eddCRGhIso8jV07LciXxMoultuTphR53EvoG2juv+ou
	 dzoczZPGKwBWVWUvFGr9d+C0pbtitazqgOG9l7jgAln2ZTo6fDt23mFL+sVkh7VzDXAJG
	 n9PpWjVzrOYcjefFvkFtkHNRbDWcCOOpGh0p62kjiYJov76csgep3SlH1uYg1AWB/VQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066795;
	bh=eJRLPd4ztYh8FeAqSRQHfxyH2jOEWY8SBLnulnFUzZQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UFN7GIeMe+C7w5bEyl82fAVeVSTTvyKl3j9SX7Lnj2S7aGk1Ymy2Sjz1ttqxSKPdB
	 fD/M3yqmaKiQmPCQgGMk79xRv5W345hH0jYhubZonpMeAyySfFX0vVjupprfqPl4h+
	 zonnsHO4loVESN82xEWgsZoE+ZJ9trlZKnm0BreodNeYO4xs6wSz5yYzGCxMeMc8ta
	 iwqwK1dmDZeljHup2vYoa3bvz3JSS1ft0UbhXGSiX9KdbdqNHYXr5yBH6S1egYREjg
	 eFw7KYUQYpbSZ0lsjZCq1FqUdjZn8bCYPNuPot619jjPl1OlkySxmSeBHcfcyHTrep
	 napdya+I3J6GA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A39A810F7;
	Wed, 23 Dec 2026 22:59:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BC7D32A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AE3C640124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6s0mF6Jch-Jk for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8BDF74008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=YcBsRRLF
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8BDF74008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:49 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVJExSiDFFSE1gVJFxPwt8; Wed, 23 Dec 2026 23:59:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066789; bh=nxT6nUvhlRhftyhMUGLRm65zSpXJ5esFAtEZRFE5ML0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=YcBsRRLFUPlTUgZFXCdi0xSs/jOfDEwWx8Z+j57kMYdFSJzIYn2AKAsyXW6hnL16b
 T6vhN91BgM6TksYWSXDcKzDZtAWvj5TZJRJU2f2Az5qESHiZa37mz41cafVXKFTl9y
 CAx9jbD/Ut8I3aC+mSr+GgEyVtylO23rCYNxqjarq/gvWWJhF7YxWi7w4CXNWUGGXA
 EdKPKZQSITcb+P/bt5YNUbdxmO7UrGwTpkOzbwWMJoPibm/ZgMA+wQwt7kqrsEqBqf
 eyxCbyc/FzI1t87+Ivqnzw/pVrODMtMk8o2bGpVy2FYEDw81Z11CqYkYOx5xkT2T4a
 AVIvmLZ7n/Cig==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250628140550.4030996-2-roykollensvendsen@gmail.com>
References: <20250628140550.4030996-1-roykollensvendsen@gmail.com>
 <20250628140550.4030996-2-roykollensvendsen@gmail.com>
Message-ID: <179806678921.962175.3165990893737853258@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHM6Wju+IwqbmvLhaEYVAJUkQpiHU2OllFGhEz5KmihSoe9HHfzja3mFpXrm5Jg9d8o9HvDu3YDMVi4LsJpf7XdVRvVgURM92+8nuGPZbW+yct0rGZ2T
 gTx6L8PQIrbrjAuyNzJvdRYwdkMw9kiI7GeTe8iF0jmAfv95rt+hqA80sVMEocFGs/8eGKq8CJlWb7KA5HOKke0SL0tpTMblQPcLUnDMUm6hqu+Gn7qGGIco
 AaoC5Ehz3xt0XuPdpP4AOtR2Tc1Gk1+vB+DTM5aYu5ePU3Izo/tfVJIw2pKoSwrK
Subject: Re: [Buildroot] [RFC 1/2] package/qt6/qt6webchannel: new package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roy,

> +# Hash from: https://download.qt.io/official_releases/qt/6.9/6.9.1/submodules/qtwebchannel-everywhere-src-6.9.1.tar.xz.sha256

I selected qt6webchannel on master 84265ac6d3. qt6webchannel-source
requests qtwebchannel-everywhere-src-6.12.1.tar.xz and stops with 'No
hash found'. Please refresh the source and license hashes against the
current Qt release and recheck the module options.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
