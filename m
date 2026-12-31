Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353AD606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 17:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WkcXQ9K9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D483980B9C;
	Thu, 31 Dec 2026 17:44:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cPAEfQpXiol5; Thu, 31 Dec 2026 17:44:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8547080B7F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798739080;
	b=h41uGNlW9r6V9HZOdqozdQVtrpk5rCa076Tc1u/494+b0pfjG9rPVyRBO9DAADspa9kH
	 T87ly9SmccZ/DKCtyIBN+vyUuVEEjFUezggHW4L//LgYgOXZKv2xivIz/FpaOqGNFrUFf
	 za0BfLvShkW9I+gwe5kOC+uuAOzhR/1EolACGybD91ksK5HGEn85NdFUrZ1sM6/fYEfhz
	 tN2Cy/CWBHCcI63q8s3vJTlG9OPjA0L3HrhUkyUQP22zGxvY899kjYQLPQObSi9x5vq7l
	 ydAqys1oK3vOcxrEavxxS+csnanf5Ui/ceK4bUz9BOLooN657GikVzoNFSwLddZeeMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798739080;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=WE1kLWdgT/k8jxykH8vf1l5sQkIMtMvGY9+EN3XiMeU=;
	b=mZpBbauw89fhile928RZ+0v1b0NQv2T3wF7fEQCXDFxivpEHn/ZQLfECJDlSBtDBlcOZ
	 sRBrxdFh1fni+SR6PorBJYIXFVHw4jx3NwbY85Pa2BqOgQWKd/LbQLJpyg16d6QWeq5ev
	 dljgoVOetCM/m/l8XWLBZFVgK9N6serDLlNdF0lHERpM02MJiJ8kxHn2ifsSC8BrJ9iU1
	 YG7Z0Cby+Nb9g5dOXs97z9vaCS0Nvj47d1X0VROF3ouYTEg1bux+gzIaCQxDRuzgNP0KV
	 PmpX9+a8hDn4rkCxWWMouhjcTWQjZCcx0OywhVcBHWQY3epWHI6wDkvmVvqnxWmfLEg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798739080;
	bh=WE1kLWdgT/k8jxykH8vf1l5sQkIMtMvGY9+EN3XiMeU=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WkcXQ9K9BWDfk/gAr19rxHIlI8LiRxvVTTMrWJJOzR1n/fqikyCgYv9Cd+tILlf38
	 LZrmbF9Y57JGd3fiXyVSaKL/bodzMZVVvXROljor6EyAlD9eXdC1a5cdtsgN7VVDoq
	 SgrM9IFRsbf27BQOpSbEGWSITRNCXXjbFY06zgxKj/vTHtp5cCgK7LOdrEoF2NNCjx
	 PyrV604rlhEBXb2ipxYHF0NDwCRxqjLItuRKFF1GmscovftRtETnaXJyBkePPwMmVn
	 xphc7I1WhPvWAwDKPy6SOKq80nxXwDZj996b9iBVw0CLkg76e1xUzAmXtVCxpruvk8
	 n1KSzKzj73rYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8547080B7F;
	Thu, 31 Dec 2026 17:44:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C83BE2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:44:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7E76960710
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:44:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PG3A4E4TtQTR for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 17:44:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 70FCA6061F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 70FCA6061F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 17:44:35 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 2329113F86E;
 Thu, 31 Dec 2026 18:44:28 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 31 Dec 2026 18:44:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:44:28 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Dick Olsson <hi@senzilla.io>, Sergey
 Matyukevich <geomatsi@gmail.com>
In-Reply-To: <179813526844.2708924.4322343485569607673.br-v2-8@benettiengineering.com>
References: <179813526844.2708924.4322343485569607673.br-v2-8@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <24638147acf05dac20cc015899fbbc3a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v2 1/2] boot/arm-trusted-firmware: allow
 fetching git submodules
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24/12/2026 19:01, Giulio Benetti wrote:
> TF-A v2.16.0 needs contrib/dtc for libfdt. Let boards that need
> submodules opt in and give the resulting archive a distinct name.
> Existing configurations keep their downloads and hashes, including
> those using custom git repositories. Tarballs are unaffected.
> 
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks.

For info, I've made few minor changes:
- I added the list of known upstream TF-A versions that requires git 
submodules,
- I relaxed the "depends on" condition, because I plan to use it soon 
for all TF-A LTS branches (which also requires submodules).

See:
https://gitlab.com/buildroot.org/buildroot/-/commit/2a8b83e9c47fd244821571adb2656cee0aa9e9d2

Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
