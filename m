Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40D2606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 04:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CYDiXDLz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbSiwa4x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72F6F80E71;
	Fri, 11 Dec 2026 04:23:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9fpDMjfgpvYQ; Fri, 11 Dec 2026 04:23:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1B13C810CC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796963033;
	b=DEzwjx30N3MZraW66sd7Xtma4JGJY7se/abQjn3AbmkigOULY0+sJzmGI/ce3azFPJSS
	 XmrkLhFdUOLVWtYz4IuZJxsRnqzlOyvdFTV5qLOukSynNTFml0uNMxlyijfhMGvy8eyTh
	 ZmktZPdHqLT033Y32m+71wdW/RikvX2Om62Ek02oDGxyAPC1SaXN4AlPzHV4JlqOZ6rBr
	 AmAitRIeSM7UeYedTxRzWfg5CvkgYx5qfrhb8xqTbYQbPeW5N/0eL2CAlFERO7BsmbXqa
	 uBPM4vcGJYQ6I9yhzeDnp9y6cFyMogarihDlAE5z554X3D3e2KOomLu5SFGV9ze655A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796963033;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zuz1cudvwpG4gr6Iom9Vo4/7RXVT2Bok3J5HqowOduo=;
	b=p1tID9/I6WBFLU+vCiebkT4MPcm0P0EbcZcuMkYreLjB7tfynw+Qr0fhep0y1sOVzNLF
	 j6jMokoPnwGyUaKi/rXcPWSmTDJFi/qNW8Bwmw37tGifwJ5zCga0EroUefVn+Y2AREkHS
	 QhUZ0MX4PtNEm9Rbg7uUrGnpdj6RS2uJVsxzUeaeBqkbmsmJggRbuungTocj9m7cOAx+U
	 xvxLuXreZfvqZoFEnSIyH/1+/5VKPeoD9BIrGPJllGdgMKzW+6R60kX8BOoAvk5LDuG4R
	 Hj+vh4k+PaSv6Feyly+HkMWjwdYoB9EnlrS9MMe4iu9L1xWXE2ghIVZZ5c1tpR4rLYQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796963033;
	bh=zuz1cudvwpG4gr6Iom9Vo4/7RXVT2Bok3J5HqowOduo=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CYDiXDLzKg3jKMJPyCQVjoHWIN8aUIP9h1nbvBNH0CcggnAdxe0CH9QYSm1A5Qe17
	 gO1HM6yTsxTzW0AZqbDBAcVOlrNiGB5VjIdfxMNmQS/swGnyTy45OJnvAc2LG3RGOj
	 lyvYbX/Yz8Xv78l4bwaxZ8gqndr0NqTMf6wrdYmWnc971UYCy6xGhj6G1UFTOPkSH8
	 YCeYsi0LrBMgg4fu6TtNqB2f0d+kdJPFoagrlj78nCiKlEerDlN6vuQGsCBRAcK3ej
	 JjqFrpkJUB6R5Vc2gZm8GIib4+tgFEtX2qFH61axnd+kH3ewhPTqT30d6YzA28CN7G
	 hDpRnp1FDi+Jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1B13C810CC;
	Fri, 11 Dec 2026 04:23:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA966778
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 04:23:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ACBBC60671
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 04:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U3ktVBTWZKzE for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 04:23:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 228D360616
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dbSiwa4x
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 228D360616
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 04:23:49 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso243097f8f.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796963028; x=1797567828; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UcZBW38KGZFW56K/zbvCuKTlpa3rpbpn/SJZP27mnx0=;
 b=dbSiwa4xppSQMpVW1hGhDD/03jF8+TzWN0082WfTYDbkUHM0Nr+V+j2Une6azS+aXt
 3lGDAQps6Q/RcNQwxvBE1Hl8z0I4PlsY+5PSFhvGx6f7R/CByb1Q7kqAqqlaesqr70+D
 cBG4Bv4BMh3VqlefIKMbt6ZzTbQuMPbVq2JQ6XKUInrcZSwHaDN1HYVLaoSwGBsYIFkY
 406ia1ko2+fXzMUV9DzMIhJHeEBFxoht6IzKt2CeqtYs01O26CoI+xtpF3bumEC6rSCk
 MGn6JNqzy7FQolu714NyaPmV+CpNLYsErmRf9iTHJ7n7bLkRGyiw1xGRET7cCmb/JNpu
 GH7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796963028; x=1797567828;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UcZBW38KGZFW56K/zbvCuKTlpa3rpbpn/SJZP27mnx0=;
 b=ZW6Bbebi/7QD4IVhp1Du3MpB/yl0Rkmj1yN+haCV8coKiWe3yPQJZbb2ymKDpEPnpR
 El8Qhyz+vqR5NwlPhC2hg1iZM5++BIjLmE+Y4lZmZBvVu+CcSjeT2Pd5xs//mQVnDOCg
 +GVi8P+Lq123r+i1w8n+KjihxMPzj9dn1LUtgLFDPgSRiyvRlM0EtWK+dJUZl53m+xPj
 7a0Tss6uNxKBAPbFyvQg3JYGqMkf7WTrL5m8oJQ3VWC3CeoDxaPx9BZS1WTN5hq+Brsq
 0gRMNAG4E9onz0T76Cv1tjVeiT4MpWVqw7ZcojRcBILiQtC6pvZ46Js2CsyF4FAPkros
 sCMA==
X-Gm-Message-State: AB4q+uHQIkTPYmMVU/gl9OLRLrM+Oi3VUNe1hpWH7MX7y1IdEQSaNdyC
 BjePYCY8mWrfIzBvbYw96jceCwYnw1t/6pDLktWpcrir79fHzndNZhnnWBHZUJ7R
X-Gm-Gg: AZFdTZdOgotnwjOiFDMUMJxERaVyD8/nhAmMZvqf5el8JY1Yqxs/7ob+VncAmML07CP
 CD1DRbHqyaugIUHXN0x1pYaMCKy1OvWyK5i1uOpPoSRaditrVzqVTzSmjOP5SvCEfAzS9yV3JWV
 Zp2TBltiKOQ1qQxTeL/qP4lzAQTZsgKeqhYRZTix0wwMK0SIzrjfaCHANojEdnBgZsQu1bJ8U/I
 KdE1UD3BlgVNDGFObh6XEywxCi73c+BB0btSH2ES04ewXwJPYecaDc/FLj3VkkatkxE7QUDcrS0
 iubz1nz2+D4KSnkRS67aoiWKe05Am6GLw9TEtJ+sGMrzxv14EK6zbKfVJXRviqxS8vCPlH6x9uQ
 rej6Tti6a6f6XFEsymyI4+GrqTQUpE88R+vjors05NEqvj4l4x0uklcFguBwmMb2MnPsGk1ZvAi
 6Twgev7NcisaYt7YK87VCexkK2af35WVv64LJRDEUSaODpz/rJG3uvxuKyXf31QS161HQZoVO2o
 GizwC3ytQSBpMjrRem152ORDioOkqxTYluYzusE+QPoa9wZtfnfSAQWXkE2iioqhlu/XZ6USJ2o
 nEjOcgEIhsaLqiF/cN6dWi0pGVN+bhHY
X-Received: by 2002:a05:6000:61b:b0:491:8462:20cc with SMTP id
 ffacd0b85a97d-4e33db0cbf9mr1857429f8f.37.1796963027868; 
 Thu, 10 Dec 2026 20:23:47 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f5f9596sm2592861f8f.7.2026.12.10.20.23.47
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 20:23:47 -0800 (PST)
Message-ID: <6b1b7ad3.5864288d.3633e5.00ca@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Fri, 11 Dec 2026 04:23:47 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-10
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
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-10
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 10  |  8  |  0  | 18  |
  2026.08.x  |  3  |  4  |  0  |  7  |
  2026.11.x  |  1  |  3  |  0  |  4  |
    master   | 40  | 49  |  0  | 89  |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 7 
             host-rust-1.100.1 | 3 
        edk2-edk2-stable202608 | 2 
                 glibmm-2.76.0 | 2 
             host-libbpf-1.6.2 | 2 
               linux-pam-1.7.4 | 2 
               madplay-0.15.2b | 2 
             open62541-v1.5.10 | 2 
               asterisk-24.0.0 | 1 
                   bcc-v0.37.0 | 1 
                  chawan-0.5.2 | 1 
cpuinfo-8a1772a0c5c447df2d1... | 1 
             dahdi-linux-3.3.0 | 1 
              fftw-quad-3.3.10 | 1 
             glibmm2_66-2.66.8 | 1 
    host-mender-artifact-4.4.2 | 1 
host-mxsldr-2793a657ab7a224... | 1 
 ibm-sw-tpm2-rev183-2026-08-26 | 1 
        linux-headers-5.10.276 | 1 
                   linux-tools | 1 
        ltp-testsuite-20260529 | 1 
                    mraa-2.2.0 | 1 
                  ndisc6-1.0.7 | 1 
                   perl-5.44.0 | 1 
           python-typer-0.28.0 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
                rdma-core-62.0 | 1 
               read-edid-3.0.2 | 1 
        s6-linux-utils-2.6.2.1 | 1 
                safeclib-3.9.1 | 1 
                    sbctl-0.18 | 1 
              syslog-ng-4.12.0 | 1 
        udev-gentoo-scripts-33 | 1 
            vorbis-tools-1.4.3 | 1 
                    which-2.23 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |        asterisk-24.0.0         | NOK | https://autobuild.buildroot.org/results/98906d9ba481c66010331799e33a06b61ef0fe04 |     
  aarch64    |          bcc-v0.37.0           | NOK | https://autobuild.buildroot.org/results/33d94c115bbc096976ebb82497c541265845ce3d |     
  mips64el   |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/e377c6c6c2f8e2658735ce0fdc4da9bed9ff16b4 |     
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/8ed4e227ba3e2a2f2612e4ab596ac3d4cce4966b |     
    i686     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/46c9396332efbf6d9f32b92b504688a45a65fdd7 | ORPH
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/e9e843a95711c5fb20169fac1ee238b8e4e49bf3 |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/18ae7f8df3e99f6158a63c61dc6cb24ff59a9442 |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/4016ea73108fec55b0a503d44a90fd40d6766451 | ORPH
   x86_64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/44a2cf8f373d2701f9af77148eb99a5fbf2c4add |     
powerpc64le  |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/8bc6124554e4a587765d0896c9b029c44d6baf36 |     
  mips64el   |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/4f7096b1f9e5996e3defd1c9c84e2d4aef239707 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/4d0b9e1d58403b34f6f0a367750074f3c6513405 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/bf89762078d6fda93995f00f4620855db998e7ac |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/181c961d026e8da240ff480cf73a31998557bcab |     
    arm      | host-mxsldr-2793a657ab7a224... | NOK | https://autobuild.buildroot.org/results/e5f3c881d821e5103530956341ac5b6a6b86ee8c |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/383b3f261be3134fb5a35a168fb46d491a785c0a |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/082bd2292039203757651750033d34bec7cf3edd |     
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/040b888cc336cc26a5eacfac03c3985158ef4521 |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/d360523224feb36eff7e93dc8b93ce441c96d6e2 |     
   x86_64    |     linux-headers-5.10.276     | NOK | https://autobuild.buildroot.org/results/f11107292498c504d243874a93f0afb3f712d819 | ORPH
  aarch64    |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/9940017413ed28c9a40f9aef925143fafa86e3a8 | ORPH
    i686     |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/ed0f33c6299a220379d99a9271bd194347e989ac | ORPH
  mips64el   |          linux-tools           | NOK | https://autobuild.buildroot.org/results/52823304830a5d353cd08549eedf22135136b812 | ORPH
    i686     |     ltp-testsuite-20260529     | NOK | https://autobuild.buildroot.org/results/d3895f8a21d9683a048fa624579ec8bd9faca317 |     
   x86_64    |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/cbd9a906c41b58a14f774ff078241979aa14097f | ORPH
    arm      |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/7cc7c9c40b3d52342dd2da0e33ffd8e21c56d631 | ORPH
  aarch64    |           mraa-2.2.0           | NOK | https://autobuild.buildroot.org/results/f4616238cd46f729a312835d68753b5492056019 |     
  mips64el   |          ndisc6-1.0.7          | NOK | https://autobuild.buildroot.org/results/3a206b9132ad14fbab290a1c8d96772cbaba748a | ORPH
powerpc64le  |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/343a2925ce2fc3d9a7c6f116c1a8d407b48ee63d | ORPH
    i686     |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/ab4878a2439b39081c386f510190d36d0dadcf65 | ORPH
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/3da78619f2d9a966811d8f0213bb52e9cbf30b84 |     
  riscv64    |      python-typer-0.28.0       | NOK | https://autobuild.buildroot.org/results/ec7608969c9d655d40c205bce315836df683f861 |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/6b22dc429bae0e3d3ae3f9c4cdf472cdd148f4d5 |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/484bd49486f03cc845dfc9cd4ed879d5771c26b8 |     
  mips64el   |        read-edid-3.0.2         | NOK | https://autobuild.buildroot.org/results/091c1dbc58bdb0f9f631f8a841a2423197625b72 | ORPH
    arm      |     s6-linux-utils-2.6.2.1     | NOK | https://autobuild.buildroot.org/results/7bd05ec10364787fccedcabd1d4c8afe6418bc5a |     
    i686     |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/7b38cfa66e888cfd890602381416459a958acd80 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/0e2907f2a4e5deb09aca20e3ff47c6e5892cf261 | ORPH
    arm      |        syslog-ng-4.12.0        | NOK | https://autobuild.buildroot.org/results/bca9b1cf62b05dc98d5e8aa361ecebecf4278925 |     
  aarch64    |     udev-gentoo-scripts-33     | NOK | https://autobuild.buildroot.org/results/82207a78759da817a262b20445a2d88ad712413a | ORPH
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/15b1d9b44501c97e406e1ff81014f5cc26280020 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/a72dc8d268cf8fd3c3b2ac42f54b378a2fe088bc |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/b473f898565c68c9b8f2d435b8592ad68803ae06 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/d424d6c6b5224ad115ff6035c3f208621e8993e5 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/93783ed7898d49bb9c470bfcf41067b670bd3c42 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/df9eacb83bf56346c2f4a02b47683fb4fa458623 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/6f81147437650651e91627eb80b109f8e9cb3475 |     
powerpc64le  |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/1bf244562a3783831410effee3af5d7f895e4aca | ORPH
  mips64el   |           which-2.23           | NOK | https://autobuild.buildroot.org/results/ce5f6d2371132f7044abb37bc86794afcf07c167 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

raw2rgbpnm-f28b903ca63b4c22... | 1 
          refpolicy-2.20250923 | 1 
                       unknown | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/19ad4290b89de772af33e8797d18d90672f96b2a |     
    or1k     |      refpolicy-2.20250923      | NOK | https://autobuild.buildroot.org/results/5a00fcd511b8188cb5a981156b2145d172c5dedd |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/0d8ccea988a4fd05b12f631ce87cc74f4f30e751 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

             dahdi-linux-3.3.0 | 1 
         docker-compose-2.40.3 | 1 
    host-mender-artifact-4.4.1 | 1 
               tcf-agent-1.8.0 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/6ada3335ffb92776cfdd295da8bcb1bc6e26a43e | ORPH
   x86_64    |     docker-compose-2.40.3      | NOK | https://autobuild.buildroot.org/results/0cfcaefd6f27e93cc8db888c245559899545aa95 |     
   x86_64    |   host-mender-artifact-4.4.1   | NOK | https://autobuild.buildroot.org/results/c79fc4e06b88a9311ad5cf290f44069e02d483bb |     
   x86_64    |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/609d30dfced86204cfd9e911638bf3cd8171dd2b |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

 glslsandbox-player-2023.04.05 | 1 
        host-python-lxml-5.3.0 | 1 
 host-softether-4.30-9700-beta | 1 
                  iozone-3.508 | 1 
                lesstif-0.95.2 | 1 
        ltp-testsuite-20250130 | 1 
           oath-toolkit-2.6.12 | 1 
               procps-ng-4.0.5 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    | glslsandbox-player-2023.04.05  | NOK | https://autobuild.buildroot.org/results/7b6e448f09eb9026d4b285c0ea630e7305727419 |     
powerpc64le  |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/3d9cea673be0890d7cde5366ec9e908ebde25d59 |     
powerpc64le  | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/7712478c2442f4e9f6a1b551c59d2e39fad1b26f |     
   arceb     |          iozone-3.508          | NOK | https://autobuild.buildroot.org/results/3c8ed117f6a7ba0945be0d2f6139cfb7015789b2 |     
  aarch64    |         lesstif-0.95.2         | NOK | https://autobuild.buildroot.org/results/04cc2781b5fed9f81cd3dbb3b3154748007ad8e9 |     
    arc      |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/019ad5e7677c04b10bca4ee95fb5a3752c1d72d0 |     
 powerpc64   |      oath-toolkit-2.6.12       | NOK | https://autobuild.buildroot.org/results/7bc7805c94c889e4f7e7da073a6e519150dc628d |     
  mips64el   |        procps-ng-4.0.5         | NOK | https://autobuild.buildroot.org/results/c65fa96cde29b1e0d0ab27c00b08a823f23a7faf | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
