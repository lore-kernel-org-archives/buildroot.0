Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76305606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mvI1RlIE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HtY0kglE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3AD6280DE6;
	Fri, 25 Dec 2026 14:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BurLPbhPUzly; Fri, 25 Dec 2026 14:20:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6D09F80DEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798208419;
	b=n58m5Cz3z92y4rLuNuixaRpKwYghMhD9HtSiXE9EaqxjWgjXT3fVdtzufKFPmCnAiDjO
	 lvfpofAtnfx94nNdwDDLg3Y4rdeRBXFzAklpMJIhVEQVHbTbQ7kUxIyCdjVM6m7j9U3sy
	 AYXok0ALnJ3cN+Say8dwmr/OWHXcM6indBp0VjeSDfNNpSWid+1AZDmV/5MDVec43Ne88
	 TMV4iDbumbvKnwap2XjW0Ja+Bq4e+QRKrdVzA8eLq+ObNX49KlQ1j5LycLB+8FaoCM5Fl
	 lX/i3XeiCYKn6c5B4ZSPUIB9E7O4b/BEOPl796Ei2fa9+NHoBAKQNT0O5d6o1eXGwhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798208419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:From:To:Cc:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kCyovx51xTuD5C0MxiAQN+WXbDEuhxnukjiYW30xcYQ=;
	b=H4H0m36BbHLPghDNhUW/W7JGjp6yNHh+bldjRcfXBmznLlMXMLivSRXylph9HkkTa3lw
	 +isCv4ePSwY1xOB/gO1hJMWMIayy/NNs1GhhvLjIUn3GFWolKFPsMHZb7tyGWtYNU1JFS
	 mVfkSh1Im2waJvySAn+IgUOmDG8o8XzJZkI/IKSByZnlR7fw+JL7ua0l75GyQXQaZ/sjk
	 7DZc65HLAzlyIb/ukSH7vthPtZDQ/R0PFRyAE5kR3UmzXw9cfEvjvSuhjDJw4mEJQ2DCX
	 F0//bsQgvaZDOkorcLpvVv1UfGuabOLUFagLdUV/BsOGHjW+f9M08O7CfXINpQkW/IQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798208419;
	bh=kCyovx51xTuD5C0MxiAQN+WXbDEuhxnukjiYW30xcYQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mvI1RlIED843rauaI6WOdtoYZJlVLYTOUjEv3COdhzgqxDUyQoOQ2DZPQUJ/763F2
	 i6/lIwfnrXHWJuR04q4MEdpRn7qMzrtxAvWfYDpmZ9QamawRhcRb9YlJ/v+a/izgJU
	 hzmITaRE4QeHZlhnA5Gpb/K2vGmd/NAUWcDOWWvJHBTHSv7XP0+hrSCUchwR1L5PPd
	 kk++vYJe5h3L4dbZj294SZgnNrkVqwkjlg/mmFWc299Lm9tRNdR9XRo36N9e+W/711
	 wgN756Ip3RFu6gXvqHurZy1uinN9OIUci8/6F3eG0w+ArPMtbUdILv+PUs4q5RRIwt
	 oHlPQFbGKUR9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D09F80DEE;
	Fri, 25 Dec 2026 14:20:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F3C61389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:20:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E568D6064D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:20:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GENjUEY-AWL1 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:20:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AB16D6063A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HtY0kglE
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AB16D6063A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:20:15 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h69Uxxgxlct6mh69UxFNtm; Fri, 25 Dec 2026 15:20:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798208412; bh=CEr9JP3f4UeKXoXUZW/tTGm/Dgw88KRfQhbcRWEj5nU=;
 h=Date:From:To:Subject:MIME-Version:Content-Type;
 b=HtY0kglEB/DJpnTXqlbI5VUnJjubhW5Kb8i3qjE9aHUkRyegVXmBwT+2apW8jQZ2J
 cWz7/oUUv9nYLRq3JAT5/ksSYqV6PDUAS0i/CqpdHHolgpnhh6yZN72RuG830e8Ri/
 uvApl/K3y8J/gFHE8fl9LmOnUUfJainEa7b8M7ujoGA78hKPokzBCqSEFzTpy4jTey
 wIveNDwwiq6r50VdnmTEHblnonW4b2opbQoI1DTF/RKf70jPwJmTJJXIdgLHs+z1X+
 lcnZrfksRjSgW2xMw0gRxFmIGYJQQVjgri/2jVVZEeakxksmTvbgc9KjASfKR3VSld
 JVGfbNYpthoSA==
Message-ID: <179820840931.647956.16834443469868728018@benettiengineering.com>
Date: Fri, 25 Dec 2026 15:20:09 +0100
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>, buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>
In-Reply-To: <20261111131926.1182237-1-yegorslists@googlemail.com>
References: <20261111131926.1182237-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBp71Vnv/AL3vLKNephI0760Ganwp9a2hZPB8Vm4QAscKa+Rza4mA+sBSiQ7GZk+AybJGNGP31CHKS16MHdwHsvcOFK1PjD3/o1zVEFfCqrH+KTTiczv
 HW+GlHtoqVKhAwyKNGL28NthquOpZ35p+UgPxE/sra4b4BYCXrQTouRzWwTjBgIz6nSHMShlNjBiYkk4snBMDrFPuYq9xCaPYI5sSaGUklJmNslDodgxQDgt
 IlhyMx947C3HP3Tnzbv9qAQOx2fIWd/QA5wAl431/gFHUbJH9Khe+gVtnYosNizzS3YU1u3HUg28PgwFN6L6Vg==
Subject: Re: [Buildroot] [PATCH] package/binutils: fix target build with
 static-only uClibc-ng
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

On 11/11/26 14:19, Yegor Yefremov wrote:
> Since binutils 2.46, ld/plugin.c is built unconditionally, even with
> --disable-plugins (which Buildroot passes when BR2_STATIC_LIBS=y).

This also fixes a more recent failure, with binutils 2.47 on aarch64:

https://autobuild.buildroot.org/results/a9f93b832754a90fc6d706bcb1d097d5aa2decad

I've built the full target binutils 2.46.1 and 2.47 with your patch on
top of master, for aarch64 with a static-only uClibc-ng toolchain without
threads (GCC 16). Both build, and ld is statically linked. I haven't run
them on a target.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
-- 
Giulio Benetti
Benetti Engineering
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
