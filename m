Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0511606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 04:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LimwTeu7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uPqsEWGz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1CCF40BE3;
	Thu, 24 Dec 2026 04:29:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZDegyUMDXGsO; Thu, 24 Dec 2026 04:29:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DCBD240BE8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798086540;
	b=LZL0u+DSdpM9plqr76LNxHI9S5kqk7gpZ1DneqjSRe11E9BfD0Be/Q07OkVOAAqoSYJb
	 cI4O5lX3qfRmsJFkFN0muSFRR/AZtPqCc7xqagKX9bYQS5EK/xZwKPS1Yeqzm/WU7NEm6
	 sJvP/wQCk1l0i9Fo/LgpopDnnyIgJP8LbHIntHUIp2LjELAEwL1cTuhFGnOOKX0fFp6Sx
	 FpDLOc4prUOuD3wSKo/4SKqQYcM92Neyw63Ju3yN2fhNdd67NVBq3lhTfOf4YSkjA6/94
	 K2AEdZ/Y+9ipkwCYJYEd3nco7kVjlj6R4OZ1ESsB1J6lMCcGLXMO0flo6rEN36W8rjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798086540;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=f5A54+HGklYJvOeqei8BwyEyKcPv8m0hbIwsk4Pn61M=;
	b=FMluhqzqN3PIGse53dt/JnRoG9Y4Njs5es+rp9fsFV1Vxi3+62jrbt567ZrQJDDlyc/2
	 o9bWhIAZfnK4PdllhP9/doI+k+S23mKQX17JStFiiz6mo/bUjjlU8uJ/B7V4TICsLgvvu
	 mafPcaWQM8TEBH+RWrL6uCbQhBLUdM7b18QJyTa7+kXApTFs1jz2xPe80vxr9+RI1OE0A
	 4EXRSrc2NL/0tPV2igXs7jkXC01ieHMxGO4tksArBOau9S8A+akfrh6wwn4Hoc7vsBcUK
	 xKwMJpVqEma+JFMVWOC/TNWL9MTmPfgjG8Yhzvcqe2h0YpMiGdi2EtIbfTm1bBRH7QA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798086539;
	bh=f5A54+HGklYJvOeqei8BwyEyKcPv8m0hbIwsk4Pn61M=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LimwTeu71H8JMK/Lbtf5J7/SNMgZg4le15TUmi9cE7QHaf+naJFDWye3OPU3EogBe
	 SCLoWkY85D2nn5icw2l0lrlfwxsbNCh8f3RWWEQUmAss8GTSegYdZTutxOhpZa6F/t
	 DpFNvVwituGEJJSTQ0untrRWiB3eVRjpB9Q39YrRJqdhpZBjWLDrvIcSnOBvFYNFRS
	 93RpVct8jR+Kodb4OusY9c3FRIIaGJ/oH0XTQ5pQH8wVy1qvc+LU2KWLXkc2zbXrzR
	 BRydRzIIaxqTHc3lDK4yfeviB7Mfv4D+dFoLi03xYBXUBqIUIpv5V3FRlF16Rc2ud0
	 lS2R1/YwAa6/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCBD240BE8;
	Thu, 24 Dec 2026 04:28:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 04D162A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 04:28:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EA1104008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 04:28:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gBUZ27i2v2ln for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 04:28:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1BAC44008B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=uPqsEWGz
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1BAC44008B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 04:28:55 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so1896914f8f.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798086534; x=1798691334; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NQ4wS5v93dkIqUley2e47c7b29rLWQ+SdoTStaDxAPw=;
 b=uPqsEWGzFJB3fMjBK0bhxlw9vPeM4LtisqmBghAZXAkDTjoSqXkJPPlu945GNtpGgJ
 YMhmHb+7iLfPdMltsf97wTCJqFmBMbnZQttZg9SC1BfogOJI4mBg5GblwgzY5gdf4TMr
 Kvk4FMZ1gvAPg/6umd5Ypw5o0fOHTt+tIPeLM9PyjuGQ5KbLvtcz/F9SQ029Fx6JuvTh
 gRdIu8EWuAIsd76c34TQm3jWOv5ux3tC750ES0J9tKmGPTE15cCICLBJ7+hMCRiyIeX5
 0Nxa1Tk6HU07XQb8jDFdHBKGXSnvEdu9/Db1s8p/1LTa/tAzyf5XjEEb1iQD0J3CuZRG
 DeJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798086534; x=1798691334;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=NQ4wS5v93dkIqUley2e47c7b29rLWQ+SdoTStaDxAPw=;
 b=yPmJIG1dixW8vhM1pWOXgfvOtJGXfCTRzTpX8JVBiy+G2p8ttU/D968K8HZL085V9A
 voMtb+o+oqRS8vpwLBlv5NbzasRjayOF2U4mIRFBOPi8BB2qZUxGxYNFyWLzvFfHyVlL
 WI30u6PhqvNuY+4sDzvGhA1StG/238HqUZcoXa/qIhSYeG8qPhIvG7yxCQz5zzSUa1s6
 N+Yq1A555PETRVPdnlWH8sip5QBboAZb0Ee6ooouPV+G6262siBMGKQvYrBnciLgVzJu
 IGeJ7S9aBU9Abks/lfJs0hfHNiakAGA0Vz59Pu6QybV5YJAmRLmV1i/FPdVv8NbWE3TT
 1dZg==
X-Gm-Message-State: AB4q+uE7qnQyIN0AZdiFVUemS02VHWWFKCoMaj+JAL8cbU1dikeVoBlc
 uPYY8jPus+ZzmSAksH+h0LBUx8wtcq7gC1MHC1vFD7s7hQgylydwHhZcFcfUAgMs
X-Gm-Gg: AZFdTZdX4Dmd6RkgLo0cHpeNbQetHKE9ZcRwjFC8dov1Y+c+y+0h51Ehiih0TrQlN+7
 BsjmikUrz5B36rgv1pqwAx30+EA3cpDy/1OVVVIXZOnqS4r2oa70YYA0o4oL9e/OYdATO8XtY41
 +kdZ3AeSM9UC7A3S7KZo3GybO2mdWCWA+Fgzav0BcAwQL8DVmxwov4H5fhmrzHAavQmqbvrKNqd
 NNhtujuveWHeubKlWe0RZP5AqFN+qFw9kvWEiNMlS1qFrrmombvOGmqkMv1zY7AHwn6BIPELPv9
 Pwbk4Mb3PkyJtbtICbvvoBXEPYKWCcs4ESIakH30+ThH98UFnKkJsHeJf77pAn+laH5Gy/Q87f5
 wlstPfQhd/AAAnLKM30ErMJ5d2rSqzhSq7QjrGgxyfvJLUQXyCIgNzsiUdmgIbm7TENQDps8d20
 n31ryTDpo8Mrelg2/I7LXq00SbKCIVZpydWyxmsIPLIuJy77s1LbyMLmxzIR0sFRB3FU2A8N3Gv
 3UaDRgvjaTbxP3WyArRl0tPvPnE4+iJ5vKYeGHeAs7hMVGrGU30zPZ6c7yOH3BRqcjYKLCz//8F
 oYjb2L/X/GprgMB8dNUI5gZzdqqfHrULuzHbW0hbLvgorH3sOAU01Q==
X-Received: by 2002:a05:6000:40dc:b0:4ef:efec:dc82 with SMTP id
 ffacd0b85a97d-4f00dc033c1mr12990786f8f.30.1798086533443; 
 Wed, 23 Dec 2026 20:28:53 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm25187869f8f.42.2026.12.23.20.28.52
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 20:28:52 -0800 (PST)
Message-ID: <6b2c9f84.6f14ebe6.69501.a4fc@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Thu, 24 Dec 2026 04:28:52 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-23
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-23
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  7  | 14  |  0  | 21  |
  2026.08.x  |  2  | 10  |  0  | 12  |
  2026.11.x  |  4  |  2  |  0  |  6  |
    master   | 37  | 72  |  0  | 109 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 7 
            host-crudini-0.9.6 | 6 
            gdk-pixbuf-2.42.12 | 4 
                  chawan-0.5.2 | 3 
               madplay-0.15.2b | 3 
         cloudflared-2026.10.4 | 2 
             dahdi-linux-3.4.0 | 2 
              fftw-quad-3.3.10 | 2 
             host-libbpf-1.6.2 | 2 
             host-rust-1.100.1 | 2 
          host-xfsprogs-6.19.0 | 2 
             open62541-v1.5.10 | 2 
                 openmpi-4.1.8 | 2 
             parsec-tool-0.7.0 | 2 
                safeclib-3.9.1 | 2 
             dahdi-linux-3.3.0 | 1 
            dt-utils-2023.11.0 | 1 
              execline-2.9.6.1 | 1 
             fswebcam-20200725 | 1 
                 haproxy-3.4.9 | 1 
    host-mender-artifact-4.4.2 | 1 
libsilk-f97ee24e561610618a5... | 1 
        linux-headers-5.10.276 | 1 
               linux-pam-1.7.4 | 1 
                   linux-tools | 1 
           lttng-libust-2.16.0 | 1 
                    lua-ev-1.5 | 1 
                    olsr-0.9.8 | 1 
                   perl-5.44.0 | 1 
        python-automat-25.4.16 | 1 
python-remi-2022.7.27-37-g1... | 1 
        s6-linux-utils-2.6.2.1 | 1 
                    sbctl-0.18 | 1 
                    sdl-1.2.15 | 1 
              skalibs-2.14.3.0 | 1 
                    tekui-1.12 | 1 
                tpm2-tss-4.2.3 | 1 
                 uclibc-1.0.60 | 1 
           virglrenderer-1.3.0 | 1 
            vorbis-tools-1.4.3 | 1 
         wpebackend-fdo-1.16.1 | 1 
                wtfutil-0.47.1 | 1 
                 xenomai-3.2.5 | 1 
                  xxhash-0.8.4 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/9eb0ad5c72f02f316a04ed4939ac8c4a2a37ba73 |     
  mips64el   |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/5e768e5ab3fca346921051ed483e5ab2c0045bfb |     
  mips64el   |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/414124684d764a9266c80946c8de3e3fd0d8763e |     
    i686     |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/d659606f248019f426dcd71abfa169d22e41444b |     
    i686     |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/19e31b792b9ee0b722bc357f511892828f02ceab |     
    i686     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/aaa8d78c37f4ed864bc0bcca87df24ef247b3cd2 | ORPH
    i686     |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/e59850aa82fad48aad6447fa4060e5b17e82494d | ORPH
powerpc64le  |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/ad938111542a712adcd61832ca46b31599a51352 | ORPH
    sh4a     |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/b46de55bbcffab134e528dc14b7f37b98a9a5a15 |     
  mips64el   |        execline-2.9.6.1        | NOK | https://autobuild.buildroot.org/results/cc14b9634426ecc49da2a5432c4e9078a6c5791b |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/e74441ca70534352cbd04903e61ca2833a0c2d80 | ORPH
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/73c1813651a916e337cd62ef079dc1908f9007b0 | ORPH
  mips64el   |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/e5b1ca7e1d44d1631013e8b1cfe0e4819348256c |     
   x86_64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/37e445d0875fb55d0cb10b1af3e349189bce506d | ORPH
    arm      |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/831da61d8437ef614a498eacbe7949b0738cbcef | ORPH
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/ce117806df103556b8af91ac4df0d03cea160272 | ORPH
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/08252c499a4d88f5e9edd1367d3c7ac5f9985cc7 | ORPH
   x86_64    |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/4bff1c0e87d2eb044d110282f1d50bad9f23b3fb |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/eccf9f4c399428ad7fb37dd11fd70e050af3569f |     
    mips     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/f5c95ef1e478eb7c9740509a0c435c62f209dac7 |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/c8f4e00717e66e38ed452c0f82878b26fe0bbcc9 |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/0ac90cb419144d98941359742cf8fa921833f8be |     
    or1k     |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/faa674c80025aafc5e2deffd05a8df1d32131462 |     
   x86_64    |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/f6506a6ba2190ab75f2bacb457bf30ec9550c604 |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/60a577212e9297ad7f660a4f1797fde3c2fdc60a |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/6f2f36dd109cbe457350a5bb095b0733f6e8bed7 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/51de95a4051a0c041b243fdcdd5f482a00fd2fad |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/85fa1e6a92f928f14937556925605841fd680443 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/b589c51ae100231414e2621d036b1ea9355f8330 |     
  mips64el   |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/7512689aa45e32561e2a9ab605eab7802b4afc49 | ORPH
  mips64el   |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/20c5114ec2a1ab1986703726460bbc22a9f6c430 | ORPH
    i686     | libsilk-f97ee24e561610618a5... | NOK | https://autobuild.buildroot.org/results/2337db54441d6d814f3d998124982caa0b9d57d9 |     
   x86_64    |     linux-headers-5.10.276     | NOK | https://autobuild.buildroot.org/results/cf972a72e31039df6a18bccef6d31ee60828f9db | ORPH
  mips64el   |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/3bca5277b5511399aa32b0c0bf09324b40324027 | ORPH
    i686     |          linux-tools           | NOK | https://autobuild.buildroot.org/results/b996408e3450d56de9c2ce91cc4252b102610ab4 | ORPH
  aarch64    |      lttng-libust-2.16.0       | NOK | https://autobuild.buildroot.org/results/8ef0f2dfa61699981b19de0922bf16af8481e7ac |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/c7fcf27245c5b3e6066b251f72da00c1ad3146bf |     
  mips64el   |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/c7a4a3df207bda9087300f23da2e37652301223a | ORPH
   x86_64    |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/df83df54120892e3fe44fd57644d10711470d265 | ORPH
  aarch64    |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/72aab8ac6ff26b408553b073cbf97430bf05e910 | ORPH
  mips64el   |           olsr-0.9.8           | NOK | https://autobuild.buildroot.org/results/8db92a4a35cd6ce84380793fa8c4beb154e14b00 | ORPH
    arm      |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/31326f02f25de1683a4dfe6462f5741ba55fefc9 | ORPH
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/b9d7f6ab3f17b182a11c63a1d34ba29d1c643f81 | ORPH
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/0b735556279cfd667320b9e1de40ac8d4c5e924a |     
    i686     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/756f2dff732cbd4110738ce4fe7d093daba826f1 |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/d2d6ffc53e135f4894082c5f9701d395127703d5 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/36203ddc76755b705d8e2b002de5dfe5203ec275 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/a50e89a6a2956d5f47f8c1b38f6bbc5cf9070e64 |     
  mips64el   |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/95e445b7d3da9ef86c9bd7a68acce5abb003f749 |     
   x86_64    | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/60d8187db6bb75a117a261beabb5e272de2151aa |     
  mips64el   |     s6-linux-utils-2.6.2.1     | NOK | https://autobuild.buildroot.org/results/a61864f8417058ed76c2066dfa63e756a900da9a |     
   x86_64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/e190ba243d05098abf209a9837696b9a8b8a201e |     
   x86_64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/ed8ce2af5c97f7729c8dce858026a1ab55e082ce |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/c88f461aa62f9619cce2577b1a1036a5de9d0efc | ORPH
    i686     |           sdl-1.2.15           | NOK | https://autobuild.buildroot.org/results/8ba010342e444ff964bb8eb0b0b9cc47027d3bd1 | ORPH
    arm      |        skalibs-2.14.3.0        | NOK | https://autobuild.buildroot.org/results/d7bef06320fb28356421dd5735321625443f0005 |     
microblazeel |           tekui-1.12           | NOK | https://autobuild.buildroot.org/results/2b31b95df8772166cee408b507fbefe4e88c426a | ORPH
    arm      |         tpm2-tss-4.2.3         | NOK | https://autobuild.buildroot.org/results/81f9a16698e1117530ae3ad77630a7f761216af8 | ORPH
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/3ec429e165d664dd4b30238b1b91a612aeeb79b4 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/e30c1f94e82d5364cf147656bf1e834aaacade9d |     
   xtensa    |            unknown             | NOK | https://autobuild.buildroot.org/results/312613c28d90bbaf2e66a5bb1572a3986ee4cbbc |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/c815c3a641535431a3803d6365ac131c6a5679f1 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/50d343cbe663b4b14f0ad52fdbe286035c03599d |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/526c5eb9e6806d6960215a5195f241c11a5d5170 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/601395eaa1f822ee98f6b2f2ab61f871660eccef |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/da10e658fc5330c55c0e7dab041ba1265d905eb1 |     
  mips64el   |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/8de7331434bf41cc7d89c0880330f55bad07bbd1 |     
   x86_64    |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/295eae1e4894efe7eb649d0d75b2e54cf19be40d | ORPH
  aarch64    |     wpebackend-fdo-1.16.1      | NOK | https://autobuild.buildroot.org/results/201c42dbf09f35b4b89e9221f94e0e7f54db1d25 |     
   x86_64    |         wtfutil-0.47.1         | NOK | https://autobuild.buildroot.org/results/b66f0cdd2d39feb0200b4b5e029e3889e66f65c5 | ORPH
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/e8135b052a22ad0a8c30bebecfd1ef6474ed6b41 |     
powerpc64le  |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/15751061d12661bce325352afc061f8538d3afd7 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                  chawan-0.5.1 | 1 
                  dpdk-25.11.4 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/31abeed4d315c4c2de9c3c6816e86a55354d6719 |     
  aarch64    |          dpdk-25.11.4          | NOK | https://autobuild.buildroot.org/results/597758489259ab4b5f594ad8fc197d8a8fb93ebd |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                  delve-1.22.1 | 1 
              fluent-bit-4.2.0 | 1 
                libkcapi-1.5.1 | 1 
             lirc-tools-0.10.2 | 1 
   openvmtools-11.3.5-18557794 | 1 
                   perl-5.42.3 | 1 
       python-autobahn-25.12.2 | 1 
                    sbctl-0.18 | 1 
                systemd-258.12 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |          delve-1.22.1          | NOK | https://autobuild.buildroot.org/results/d9c79d6405d27f833dd8980e48f52e41a555051e |     
   x86_64    |        fluent-bit-4.2.0        | NOK | https://autobuild.buildroot.org/results/0326b2e975b4c3ca177b50712dd6e88117b3d3b7 |     
powerpc64le  |         libkcapi-1.5.1         | NOK | https://autobuild.buildroot.org/results/e185862648fb20d38665699e7c6adc45c6bbdf4a |     
   x86_64    |       lirc-tools-0.10.2        | NOK | https://autobuild.buildroot.org/results/499df8b0fd2549f480c0ce48f9966a5c2abe1532 | ORPH
  aarch64    |  openvmtools-11.3.5-18557794   | NOK | https://autobuild.buildroot.org/results/7598f27d43637938133dd40581c9766a5049fc73 |     
  mips64el   |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/cb4dc50884ba3f091ec7c4dbecf0544dd54dc979 |     
   x86_64    |    python-autobahn-25.12.2     | NOK | https://autobuild.buildroot.org/results/d4f643c947f13227e04ca0a6f3644b50f447deae |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/583e8a34f585783de017b003d5eb6a5bd4556882 | ORPH
   x86_64    |         systemd-258.12         | NOK | https://autobuild.buildroot.org/results/379b18c1da670eceb31404a69f44c4fec98206e2 |     
    arm      |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/2edcc480214e2d3948fca70771ddd92fd5bdafa7 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

              dropbear-2026.95 | 3 
        host-python-lxml-5.3.0 | 3 
                  gensio-2.5.5 | 1 
host-netsurf-buildsystem-75... | 1 
              host-rust-1.82.0 | 1 
            host-skopeo-1.18.0 | 1 
                  iozone-3.508 | 1 
               libnpupnp-4.2.2 | 1 
                   linux-tools | 1 
                   llvm-15.0.7 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/b561b2b91dbe939e21f995cb20add02e2e4e2736 |     
   arceb     |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/09bffc6e13f66e880df7732684eee300b03b5b7c |     
powerpc64le  |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/b39d4a84071093abb0c4243deb930ac7dc5417b7 |     
   arceb     |          gensio-2.5.5          | NOK | https://autobuild.buildroot.org/results/a5c2dc3fc560bfc3f5dfdb483e993d6d547aaedd |     
    arm      | host-netsurf-buildsystem-75... | NOK | https://autobuild.buildroot.org/results/86cb328343695bee83ae9b1cffc567a89e4d91a6 | ORPH
   arceb     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/6eac17958a206e1211dd101028db7292c7af94f2 |     
    i686     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/8d8fadae59cdf113b9bc53cb233eb90e6539ea16 |     
    i686     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/7a3b64147b99e58add735dd167c987a7dd2113d2 |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/72c2f5b2406b8b2e91b69d42204cc76eaa13faa2 |     
   arceb     |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/6abcf97d48b74450ebaa53df5edbf6c18ece68fa |     
   x86_64    |          iozone-3.508          | NOK | https://autobuild.buildroot.org/results/c77db1d155e23103dd78d7c946550bf7f38952c6 |     
    i686     |        libnpupnp-4.2.2         | NOK | https://autobuild.buildroot.org/results/8f4f97fe6faf87c41e1555802e34e798421a73b2 |     
  mips64el   |          linux-tools           | NOK | https://autobuild.buildroot.org/results/f543fbaa3d70075b4d8c13944de17a51dbd7281f | ORPH
    arm      |          llvm-15.0.7           | NOK | https://autobuild.buildroot.org/results/99860d433edca35c26f0509729df13092861ffe5 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
