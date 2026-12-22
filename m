Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00760606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VBqhe2en;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Z6HmPYZm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D43D880F36;
	Tue, 22 Dec 2026 18:38:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fbuZQw4YnlSh; Tue, 22 Dec 2026 18:38:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1753B80F32
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964736;
	b=RveQHFKIiYFStIsRKbUJFkuRHB3b5mwPH4B/xaA426QwLs0g98CrHCU3odIr+C8cII6w
	 4V43soNNSv64ymBiLAKwEYD2b1VYh9MHb9PTkIpaJ9yjQtuECQWIlIvWP9HxaZDFVwkJB
	 h9iQR2D3ok3qwLL/q1HF6fle9Dz36hhG7TKZgV3mvhDGDTH4LPzzgevJ0kMptyaNoi7U6
	 pRsw2xTLnTxgjumpI2QFWtTEkq5wnhsLamQfMA3dGO6ed+Kt9YLARtn51+IF1BjWuBG1c
	 8f+/DJMQSgLr+56KlinqBIG7xJ0cIioFJ8WgnExisX/Oz25PeuNexgJZEkT4BWmBzew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964736;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5whtl59V7ennOB0fOW4htpj9pnPwpMT9/e4XKUOCvdw=;
	b=lpmj9DrJN577gpv9Nqz4gDq655kyvBPMIIHvoaBtYXuZYXRIiLd8lWaBnsoga6oQ8epb
	 HCYMrZsvOybJbPOjTAhyGRKYyHmC3YXpZmuU1kh8Kb0eI1Kb0GdV1Kj7Ok4uDP3b6i7P4
	 fcz3whEJFmXPm0mWBlE2JYTTibT3Ee/SGbAkPKH2VGePivOFRBD7OSRnq3ZVw6qbyjwfw
	 ZLna00TAzpy0KJr9VVCd9zYXb6QOVoNGMmiOeAuOprVH5Bs97spbzD9keOoS1FfpUN9DU
	 MtcXZvUnS8XoCid4To8mCpWJXMxbZ2FtwsWT1su4yL9x/2wzzf78a3ISmGYuTK/F/0w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964736;
	bh=5whtl59V7ennOB0fOW4htpj9pnPwpMT9/e4XKUOCvdw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VBqhe2enqRj88tNmPg7Ni2tsZVv99DDD//uFTUMJ3xxQZsJUVJoVeAN5FmtykKCaG
	 YXAEKXSthkzBl8twTEVUNywqY2ZUPMKKogxDn4oZlOO0qudx5hM4DV5MU2LogLK4CH
	 PClLzEQ5tMK9dV52fksWTX70kXIu1xxNM4+9vhH1s1qICA4Go/ydYXmLmFRbDZTT+S
	 HBLwwiOduFyDSvCgANLpCP70oZe84GpnqnbILcKuJmueqmqGVzC5HcZ626pMankXzx
	 67vbHnduWFU93iT9IZhUtmI1DSXl+LxAV1YNH+K6NWJpAdCQBCiaP3xYfOmlP1GxAR
	 tUcVtSfo82pMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1753B80F32;
	Tue, 22 Dec 2026 18:38:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D1BFA352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CF48060AD2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tfY6-su8WPTo for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D05CD60A95
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Z6HmPYZm
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D05CD60A95
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:49 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4l4xQgzQW4Wdg4l4xeScI; Tue, 22 Dec 2026 19:38:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964726; bh=tsFt5oQ/3V7BrIblOllKw/F5fgJUjUY081554tKxER8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Z6HmPYZmb+U6pmiCDgDMFfOlvUL/sVIx3+9BSuJzfwZnaZT2bVXaqq62iK/c6mgyr
 NXP47IBHzQYRq56BpjdfC0WuPx56V1W5BD9XzeJo7skyKQRk0o3GWxKEmNQTi20RwI
 6T5j0NxEl3slJZtpg9Ix1b3wWDTn2ByiI19nQ3zDvbwpxmk14cxGgK/FXdmMCuOBS9
 msevSGgGUMB3mtU/kLvr/0nq5h070sdRbjlIJe4EAcWMPb4TOHBE7BSz+3R0siMNjM
 uYFa2jSJwpUbIkzFK4i/nomTPono97ByY6tofkiA7EqQS2EUIjRkHXsw7uvhjvR64H
 cUx4Y2JnAc1gg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:46 +0100
Message-ID: <179796467209.2252777.9280800796009642981@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260304111659.944878-1-chakrabortyshubham66@gmail.com>
References: <20260304111659.944878-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfApsk7oj/FEwWlEwE31dYYQ0SPN9y2n7WRFQpn5VCTUlsTsifyl395CsEE6ec7A34pQnstFZEnkEuvQLWvouype9Pnna5qxKP2/7CBd+ehDE4h8pCzHV
 AFTeTx51bMoOWF1x1HKFwjRu9Bc2s3UCLoPFwHBYDC7F6beGP21/n/ISWvmIfBwKJ8GD66ECD4nW0KOd8k/0OnGiXjHhXE2eevbhpCUC+U8nHYgSM9f9q43p
 tHHL/Wx+mighU3PiWautRnN622By5us/neTDwC81Pxg=
Subject: Re: [Buildroot] [PATCH v1 1/1] package/alfred: bump to version
 2026.0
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

Hi Shubham,

> +Upstream: Pending

Could you submit this fix to alfred upstream and replace Pending with
the submission URL? Please generate the bundled patch with git
format-patch so it has a commit ID and a standard diff.

> +ALFRED_VERSION = 2026.0

I rebased the DEVELOPERS change into your existing entry and built
2026.0 with the Bootlin ARMv5 uClibc and ARMv7 glibc toolchains. Both
builds installed alfred and batadv-vis. Please keep a single entry for
your packages in DEVELOPERS.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
