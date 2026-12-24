Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ADA606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 23:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kHzz/vO7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Nao5BGsR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C73E86064E;
	Thu, 24 Dec 2026 23:24:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pK3zitJzc2EC; Thu, 24 Dec 2026 23:24:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 19D5060652
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798154656;
	b=O4T1k56ZjJtQujbofdH+MeR37Z8Ss8sgQ3Eb/qBvXEK3PNUpQlmLKqqGpBu57PltsYy8
	 c7nOO3036TdFelLYinVSjMFEUkOZuUwb9BN6vF7z+F16OZ2iMErBBGW7p4pGqC0YK9HOV
	 SDknv20xwSz3n0eF1xPhvW2N0adATh3RO3RAT0zUP7RlESosq874mfK1DNjxGM7ujhB6N
	 ekRcBMiTnC3qSonMNFCDGedOSJNehcZYu64lhKvqwt7spZ95VAyTuXA5X79LpB9PB6MMq
	 HueKyFPr6A9RjD1/F+8t2DajBAP6hNZUr+CE3JHxwTF9e7vWHNYP1bKs0kk3OS4Jhdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798154656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=SaiDtLHtGzh3yAU7gVCIo5re4bXZZTH6BOPFjIaVcdA=;
	b=rc8EwcNv0AdAxPZQyYe0p2hr3u6QckpYUF+V4gfXn8FbxBgRn4rwCkWYDqTS8G5wnji/
	 S0Ex4GYjQb/fu9/IXaeVUbPOqes5+h/nfAuCf2MfyOM7CvTbcz05KTE67b1FmwlMkHPvw
	 8pB+fBK8fb+5LvP+psB05YvSyKOUBy4ZKM2suvQcdOW2niU0+YhlQG6kcwOWKbI+Nk4Fd
	 vXRGEAiwJ4dCayQeW+kMY9jiLWGlEX4wGOMw7kUBRiFjbb3ItCwsVtFXkngXP+5L0f3Ks
	 d+5PHhNHhqevq/eTWj+pU738bDwv/oA/2hscF+TKISm7SSrgokj+4eDQLXFD7NYCOUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Nao5BGsR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798154656;
	bh=SaiDtLHtGzh3yAU7gVCIo5re4bXZZTH6BOPFjIaVcdA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kHzz/vO7VsZynjKXwqHziuqa2D09t0nGqudKpYfekoA/Cqa+U9dce0kbGEM1qSBPW
	 fXUHkxAXIPGmNPzKZXI/6U+m7I2+I3UyZZAsAAZVJnxP7THU7ajVVOlLFGl/BJUlxs
	 QsyXu42MiAb/uch2gn6fqgXe9Q2HKBUQKkzhPLI48Dnpe+viywUjMw7O++BEm7yIWI
	 JaqcR8D/ffr6Hnd5EQRswo0GRIzXWe7JFVezg+05lrf+75mc978Sfu62ZLf4gNzNIE
	 YnmCtnxVQkVVmRzoLYHr09YIXuDGo4Q65I3AkIvgjWHeItpy7pcrEn8pZphQIfFCIO
	 yJ6+5S9tD+uvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19D5060652;
	Thu, 24 Dec 2026 23:24:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 51F113A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3808A6065C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kqTDbm2odIyx for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 23:24:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F074F6064E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Nao5BGsR
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F074F6064E
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 23:24:10 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gsAJx0dWIbYILgsAJxbuwL; Fri, 25 Dec 2026 00:24:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798154648; bh=VpGW83YHuf/2Ut8/JPTj9poYQ33d0hvjYoZmL/reExI=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Nao5BGsRLYW1MfWhGZ86XMtjwpE2pzKOhR7IwAdBaepHR5sg2ysdsz9pgY1qLfBrF
 tL+kRbMfc9vENaFkxR2nWAvKE1Vv5V3kbfFaHjsxC+oZfO/kPkAvxiudHJ+dmkrJWh
 VR2Iwd1pyxVzrcRcVMfNIxAo9imxhBKeQgStv45l6HujfgMOLbEBeSmdaXLlnsCWzX
 cSx4qUhGi4uzRCPhfrUehGfduREGKBd43DFz/X5CNqc2ZOFZoHmxfcC2ylGkZMCg8b
 j1yhAS6p46EpD8q9uiHH0x592XOhTDai0+b7MajELZBs2xwZaL3YvB+t7bV1EePiq2
 HbgvrOMmtb7Og==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Adam Michaelis <adam.michaelis@collins.com>, buildroot@buildroot.org
Date: Fri, 25 Dec 2026 00:24:05 +0100
Message-ID: <179815464567.3095649.128723400452733201@benettiengineering.com>
In-Reply-To: <ay0wNqDxVNPlO32z@windsurf>
References: <20241104-feature-linux-kmod-build-from-staging-sdk-v4-1-69dd47edc4ab@collins.com>
 <ay0wNqDxVNPlO32z@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOu0A0WZ6u1lgqg3buyqGnDcNtlSmLfiOoIuidT+Fj23P6iYFvAzgiDYyCnxe3/poeOapnI9YxvdwX0OrVqyCgZX+pbDLKfo2h63z3XeYqEy8Rxzza1J
 c9fEVkgbami1Snxl3vhv7TmKEuNVcMXsbL3rLDoL2hYz9nuk5/OlTwL4Mpoqrb0Nn7iOy9FXrml/WNEclzsJIgn4D8XuvfQUA9nImBYLQs1Zl9Q2HzxUh+Mr
 TXxNuupENOqm8tX7uzA7e7bzJ9bOq66voFCOBMdGSRFe7785xF0UGT42wkQVEQAHcFgA6EC9IaDjCyjvUTt6zw==
Subject: Re: [Buildroot] [PATCH RESEND v4] linux: Install artifacts to
 staging for kmod build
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

Hi Thomas, Adam,

> what about contributing to upstream Linux a proper make target that
> installs what is needed to build out of tree modules, which we could
> then use in Buildroot?

I agree. Linux already has scripts/package/install-extmod-build, which
its Debian, RPM and Arch packaging uses. A make target around that
script could be a good start.

It would also avoid copying all of certs/, which can contain
signing_key.pem, the private key used to sign the modules. That key
must not end up in the SDK.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
