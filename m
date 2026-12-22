Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EA5606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V10iO36k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ea4iLg4G
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E9256078F;
	Tue, 22 Dec 2026 22:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Eou3hO1p5hiJ; Tue, 22 Dec 2026 22:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3CDAC60A9A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980040;
	b=agwXUmDrp19mMKExHEne5Q/lqrZzOuemyn4ccrp3Nj+jnFcX1N0hsMPGzj+QAATMVZ3Z
	 PVdLumgu81j2Hm5Qojpd7PDp3CSlrqa3Dkyc/OlcPbGmRiXdLYNoPQ1psxam5bUxoiJmz
	 hb1aNNmn1zc/6gbQHR3P/qKrTNI4shyZzlnVtmXXu8kNV7+f3X4xJDZioD8KEYHDnzy0K
	 KWs81rDTTncYK0YF8pVTD4KRdUa6xl1NRHl9zs/wAVBaS96dyGIU7b57HhV7ggpepL3uS
	 FXjrpiBCbRPWXbg49wFfoXIshmhsPiaqRlAzZ94rF7ck1aYH/54Gb8TGXyeYa9Ff68Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980040;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=MoLlRUXNP5WjpoCKlN2BIkXb2Ph35A9niuAZbAF7gNc=;
	b=A6AIEbgebCkkY3A33cnARfaPjuG/vdiJN6rTM+XiDioYwVUSWD9MMq8C++Ei3307RKhh
	 PKNmMzMu9G4jwcOwlBU6F9LLILT7VzzR32DZcedL7NNSL5cLJKpDos1uD1QAFOZ6oXpXV
	 IsI4k/snk1Edett45NZoA1FOrp+SdJIELWAdkn/bHvE5CBaY671zYSRQlsz+ICd6R9js3
	 8UAAnXGEANWloG75aZImX5sVIaWXRGdPs7Kbs5rp4nG+t9hSuz2iSfwOEKojjHKAoU8Aq
	 u1nGAD/weWcnGzubb2wJg8hkhszJn6NH6IjYETaP4RfS9zz/pjnH3C2RvaQmnZ6JJdg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980040;
	bh=MoLlRUXNP5WjpoCKlN2BIkXb2Ph35A9niuAZbAF7gNc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=V10iO36khXYLbVcI9l3I4cNTHDQDXjjbR90QI+TNpM4cFxstsm0dn1SGq0/yp+uNA
	 3v/ta34iLLsZ/PBS9/MtfyIGP93KpAtQPean6WqaGaUwF0dYA2bzmMAUt/xtJjmImj
	 l09Y4uvlZRdCo2KB6qNy+LYMDwcSmNTKODNAev/7/Dcz5vxorcuX4D0HAdTkmVbHBy
	 BIuaBJ/wHP0y1qYH2Dg3antsQQKceH3LJBQhAUVin22sZ0Igp9pdnwbpBe3AEKAfua
	 yYyjBvgYdKJK4RM7Tc8wthsjKbrTPU/vqmTH2UXTf67o1XXRnwMHIqlvs7RsHRtWam
	 N5fy68jlv1tYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CDAC60A9A;
	Tue, 22 Dec 2026 22:54:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 73D0E30A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 657DD80DF3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BSMWBIJQTzC6 for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6A1ED80DB1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ea4iLg4G
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6A1ED80DB1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:55 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jxxSCy3W4Wdg8jxxf53O; Tue, 22 Dec 2026 23:53:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980033; bh=jpaJ9alD620n6rsk6bLla3Obdq1VavYQ3hZBCrVerjM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ea4iLg4G8OvF6Puw1+DPgQtcT6FcN6aCFVEMY5bzS6Vu7hBCzyLHJu+oxqk0RpoUW
 H7hGp12nn41Is8azX21YxM/6apb3nOGeJVtFO0PiHq89G75UQvSadXHv1Mo5UykN8B
 2RfQCUmqj3o+0lnJYuXq8c1dumdFyT9kzzk7x6DqwoPQUcnkdhHLdqUj1AEkCgL1l6
 tSmogBF+quNaocktFgZDk055c3wOmtNWUlegLuirkf3UDnbLSCpjvzHB6/xEUpTGlP
 G2nr2ahQFw2mkG461S4qSxZq5usvEPwxc8/VL02BjmfOscP1RMqxAW65KOfcHLpxkS
 CSMFmoWxOFF5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Sen Hastings <sen@hastings.org>
Cc: buildroot@buildroot.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 22 Dec 2026 23:53:53 +0100
Message-ID: <20261222225353.1491061-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260306174000.1251247-2-sen@hastings.org>
References: <20260306174000.1251247-2-sen@hastings.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCCMbagyXyL1cWiQUb1+ygWCeItEKplctbCxIK4r45GR92NOReW6uYinSNwQ5uGNWl0n2eEaF7NfvL4zdriLMkTUiWJ/8nha1SExJDnLTo66O60wuye9
 l28vOg2lEgWVLOJhvFbJlcKBeSm5Pg+65AX/DDX+rVA+cH2ozAYdtDaVh50yqlxIFR9vKLONqFaqZsPf4dEIZDmnGwRrEkKqI0Lw988Y2PVIZ62VtmhA3gSG
 FijBEyfA+cB+b+m/99zy+1O7sJi/SA2kauVgsD5z0hjuZDfWkWdoOczS+k3Xr4ph
Subject: Re: [Buildroot] [PATCH v3 1/2] package/hls_js: new package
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sen,

On 06/03/2026, Sen Hastings wrote:
> sigh, I messed up the package name in the developers file,
> as well as missed the typoed version number in the host package
> makefile, resubmitting.

this is not a commit log: it should describe what the package is and
why it is added, while the notes about the resubmission go below the
"---" with the changelog. Also, 2/2 (mediamtx) of this v3 never
reached patchwork, only v1 2/2 is there.

I've build tested it on top of current master (033496e3b6) with
bootlin-x86-64-musl: hls_js and host-hls_js build, release.zip and
LICENSE hashes match, and hls.min.js and hls.light.min.js end up in
/var/www. Some remarks:

> +F:	package/systemd
> +F:	package/hls_js

entries are sorted alphabetically, and directories end with a "/"
(the existing entries are missing it too, but please don't add one
more).

> + package/hls_js/Config.in      |  7 +++++++
> + package/hls_js/Config.in.host |  7 +++++++
> + package/hls_js/host-hls_js.mk | 19 +++++++++++++++++++

Config.in.host is not sourced from package/Config.in.host, so the
host option can't be selected, and host-hls_js has no install
commands, so it installs nothing into $(HOST_DIR). What is the host
variant for? If mediamtx needs hls.min.js at build time, it can take
it from the target package's build directory or from staging, or the
host variant must install it; either way it should be added in the
same series as its user, and defined in hls_js.mk with
$(eval $(host-generic-package)) rather than in a separate .mk with a
duplicated version.

> +# HLS_JS

the header holds the package name, i.e. "hls_js". And Buildroot
package names usually use dashes, so I'd call it hls-js.

> +HLS_JS_LICENSE = APACHE 2.0

SPDX identifier: Apache-2.0

> +HLS_JS_INSTALL_STAGING = YES

there are no staging install commands, so this does nothing; drop it
(unless you install it in staging for mediamtx, see above).

> +define HLS_JS_EXTRACT_CMDS
> +	unzip $(HLS_JS_DL_DIR)/$(HLS_JS_SOURCE) -d $(@D)

please use $(UNZIP), like the other packages that download a .zip
(fmt, urg, ...).

> +#locally computed

"# Locally computed"

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
