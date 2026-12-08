Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A941606A32D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 04:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qlbiHY8I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfM+nT97
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1C1240683;
	Tue,  8 Dec 2026 04:26:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wybhueg_FJMc; Tue,  8 Dec 2026 04:26:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 306FE40674
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796703993;
	b=FVId1aLBMr1mI9+fG20EGbgCH8rIC4wqQpi9esL96UoOokdlqe9SBl+FEk0pegXXLXB6
	 ww5jc/WNApCM3Qw+gzmS3mgf49ZURnZQtVFGKVIWdhRWdJO6TQ4gkWUVJT/PLI/4jMwXk
	 q/5qQ12BaJMPvDgm14LmN7wJYYzgBwoAl5zds45jrghbEIHZyDlfcTfPAs39+HymLJkv8
	 rjrd2ZPdzECcbpWPDM6FRc9j22i6BFTCcNdVCe1dQnOQDXbcuc0tuOHAkBWEkbY5gR+3s
	 plfg2EJgOmRaI3Dl9KWOyP1X+8EEQd5D27nBia8ClvGEZ/eEYpjpL90tzf0uaE/GQlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796703993;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=nBDDBHHeFAHE46SobW5OydjNAIGzlqeOOS/LqvusvQQ=;
	b=ZStKO9c/1ggDKX1euKyMfjC6TVASGdPsPa2zwn+FPla+6TNt8iWoSb0XDOBEofwgnXUX
	 IVVu1ffkfMfn0rHF1wIInFNDLe8unmxijawo+0KkXC8ZQKxaTVYxrZosHyDLJUGCk1iO/
	 Oru4WQtp/XsJ0FuRhMBi3Xx3jvLQdVRcPJTduOH7rxxLz52s2Sd8K1vtz8nVlNtpPS27Y
	 fGSfcYZ/rWY+PFYMdsidZJ9sNBvbHfwva5b8BL8oo5ST7C788pG1jpouuWCYy4ggqC/vZ
	 NpVn5n//ix+KhIwwbEjcf0ng5+PBzFJ0Owz6eQ8df2Re/VAhgEEkq8VnCGt1nzHJQcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796703993;
	bh=nBDDBHHeFAHE46SobW5OydjNAIGzlqeOOS/LqvusvQQ=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qlbiHY8IIyt8Ja18bSDokrQjlcRjqnbyJtPnbgSnObM5LKsdaj6vc1kcS6XPKKPJI
	 IcW0LCnhBMyzTTHp8NJRzJZm0ZYf9csC4tFIKfV/u0WEFQKvVCmjvdUpacyvjIO9Rk
	 lN+riRayCnouTWwFQyvIoJsvHCGOmLMRdbOYEiEBiRDLWJxUiWA+dsUbWNufks1rpd
	 WDnqkqGS8nHNrbW7L6vwu3oMap6olRwiUr9/waQTcuFAGu4iPekdFCxJ0f3FfRMnT4
	 DV14Q7jXn8JGiHlCegYmoSbjBwhA0eh5ncQyJh86Kvf3F3j4Nioa6U2+cyMlG9ttIt
	 +ENEzGY1R/WYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 306FE40674;
	Tue,  8 Dec 2026 04:26:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E67B2FF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 04:26:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 802258104B
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 04:26:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zjDKra9ORoxM for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 04:26:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BBF248101A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YfM+nT97
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BBF248101A
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 04:26:30 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb6adaf0f1so2355425e9.0
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 20:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796703988; x=1797308788; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HPafLCNuc37EAcqGKFgxGdwkgQuGba38JSCUgAGxun0=;
 b=YfM+nT972OFdMY3R3rWLXbXyxLETl4DsJKEGZcnRhvF+aqfe+kv0uJL6+NnC5QpbS2
 Xx6svxgp8NdzPQ3YA2xNDWIFtlhK3xSjZ7qw5GFugZxq1DjFKfSAcd+BAurYcbXS9k6u
 ku7peYIeg6rL3TO+kj2Xvd/YZkv7WPNLhctiye38UG3EJbcPQoPrEFvETef4xs5YmsGo
 OZwlzwQ5tg71JDNMHkZM/R4XShjLMO4RATYcapnNkjWTlMS7Yr1qBDEFf+iGyUi1/hwf
 sXVFYzp0WSS5dCO94SUhCoik9QUNd77wp4A+377WHAhUVD77CdtMK2g52QDcmOT6CawC
 XPfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796703988; x=1797308788;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HPafLCNuc37EAcqGKFgxGdwkgQuGba38JSCUgAGxun0=;
 b=nVA9oryWihvgkpMbNdATBd1ey8Q3NbAiyY522YAI2sa03QhZ5B6D+l2pMq+DLwSW73
 x6rEIRmx4osSV4K5iviJK9E/rJEFv8Xe843AiNHkzyLx18vN9mGw/VAqaT2bVZ9sfDVj
 HqBmb8hNn5x+2jw2jQZsYc2oDq9Du5NZBWB/RUAPA4VtvYL0rN8o3mMB1wdpNyGUtVtC
 qEoRBZV/7NUqT8UVGjcENMsissl8fOjNtZcQV2YFTeVa5qf0BvE8PcA9JeYS/c0APF/k
 94hFh4qL5d2ppChGizIQqnCX3AUKuXKm1uOWkVfgU0qewV5XjB9uZXR/vBJTWKEn4dj1
 xJNw==
X-Gm-Message-State: APuU4Z8u/tMsOuf96dutUUTWglI+dz00OIooDsyraWd8EaNBKOFmJiBy
 65W8+C4mbFsOxIscBwZ0oYWetxtrfArOUsTJ/yY6ybHjU50gW7VEDZL9y/lcsE30
X-Gm-Gg: AZFdTZcJGuz/PHdK5dD3TDIT2DYY4lnb8G4lJkd+IfBgK3lV6v44BVs2LOgssxPRFs5
 yln4/8u5ZtNR/8PzE/u88MJHTnhxgllEk+lnrz1NyDY6PZVkQhZWVIQ03jk2q6NM+heuVlRxgGJ
 /ZFHytt4T/IbObPt4JVCvrIEYZgCbccYXiS/T3LxDfZmbFdsUh5nAe5HyywKtj5R2L5wBkmTWlG
 uHeqbKhXqwJy0zaS96iOgI7hOB4ccTYTsuaURE5jGreRPEpWrssmnlGWdvW2E5kOBUuriUsx/ub
 MYvIiX5/9LX34eUYUb4RG8wVC7ZKudvM6UMoPbC27lv9LQ3Mm0WB5EtypjYlA0LKE57F9R5VpH0
 eeaPMuRP01bValLgpHXIQaO6x7GncDo4yPlKPw/2utFW/qyjry0rPeNoEeUKUvNJueiCx1CSAn8
 i6b+tk90fTX7A/XjHHK3QKb06xoBd2zWSDyZu2WwCpPw5OJEGZaCX9yfQ3GF9SlaSm9vkBcJt0s
 WwMwn1NdMkSLi+8vBcVEsbznU42s6dE0ube53G2D1OkOpbkA+50iACNeNwdW4PoALBWkwwLG6Ad
 /chYljlE7HC7PESifPOdU32ZEWBewtbh
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bbeb8d0de5mr234096135e9.28.1796703988064; 
 Mon, 07 Dec 2026 20:26:28 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c3b1easm42947735e9.10.2026.12.07.20.26.27
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 20:26:27 -0800 (PST)
Message-ID: <6b1786f3.fd04af5f.342a29.20b9@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Tue, 08 Dec 2026 04:26:27 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-07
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

Autobuild statistics for 2026-12-07
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 14  | 15  |  0  | 29  |
  2026.08.x  |  3  |  3  |  0  |  6  |
  2026.11.x  |  2  |  2  |  0  |  4  |
    master   | 38  | 73  |  1  | 112 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 9 
    host-mender-artifact-4.4.2 | 4 
           libwebsockets-5.1.0 | 3 
          usb_modeswitch-2.6.2 | 3 
                 haproxy-3.4.9 | 2 
             host-libbpf-1.6.2 | 2 
               linux-pam-1.7.2 | 2 
                    lua-ev-1.5 | 2 
                   perl-5.42.3 | 2 
            vorbis-tools-1.4.3 | 2 
          aardvark-dns-v1.17.1 | 1 
                  bcusdk-0.0.5 | 1 
                 binutils-2.47 | 1 
                   bird-2.15.1 | 1 
                  chawan-0.5.2 | 1 
             dahdi-linux-3.3.0 | 1 
                 dovecot-2.4.5 | 1 
                   duma-2.5.21 | 1 
              e2fsprogs-1.47.4 | 1 
        edk2-edk2-stable202608 | 1 
                    emlog-0.70 | 1 
              fftw-quad-3.3.10 | 1 
firmware-utils-c42a3bc53da8... | 1 
                  gnupg-1.4.23 | 1 
         host-gcc-final-14.4.0 | 1 
             host-rust-1.100.1 | 1 
                host-wine-11.0 | 1 
kmsxx-4d2008f5893a5d6ea2b2b... | 1 
                 lcdproc-0.5.9 | 1 
             libopenssl-3.5.10 | 1 
libyuv-4825d9b29eea4dac2460... | 1 
                   linux-7.3.7 | 1 
               madplay-0.15.2b | 1 
                 mbedtls-3.6.7 | 1 
                    ne10-1.2.1 | 1 
             open62541-v1.5.10 | 1 
             parsec-tool-0.7.0 | 1 
               pulseaudio-17.0 | 1 
           python-typer-0.28.0 | 1 
 qcom-db410c-firmware-1034.2.1 | 1 
            resiprocate-1.14.0 | 1 
        riemann-c-client-2.2.2 | 1 
rtl8189fs-13bbdbc750bfaa37f... | 1 
                 rtl_433-25.12 | 1 
                safeclib-3.9.1 | 1 
                    sbctl-0.18 | 1 
             sema-linux-v4.4.5 | 1 
                tpm2-tss-4.1.3 | 1 
           uboot-tools-2026.07 | 1 
uclibc-ng-test-132c6134d691... | 1 
ustream-ssl-5a81c108d20e247... | 1 
                    util-linux | 1 
           virglrenderer-1.3.0 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |      aardvark-dns-v1.17.1      | NOK | https://autobuild.buildroot.org/results/c67f81a4dfa53f497aa4d823defbbaecdc530ee4 | ORPH
   x86_64    |          bcusdk-0.0.5          | NOK | https://autobuild.buildroot.org/results/3c9b8d243fff8f00af77bb03298eb1d53af8c764 |     
   x86_64    |         binutils-2.47          | NOK | https://autobuild.buildroot.org/results/18370332f4f1940a680ab9b2aff2852952b24ffd |     
    or1k     |          bird-2.15.1           | NOK | https://autobuild.buildroot.org/results/8f030603ced5cf98bf318858d21bd38aca70dc5e |     
   x86_64    |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/3ab2fd8c10b2fa873dd3274d9dd6d417e035c94e |     
    i686     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/78e7079b0b3f9e451ccc9a7f9807dad0526d6665 | ORPH
    i686     |         dovecot-2.4.5          | NOK | https://autobuild.buildroot.org/results/07c9eacf87ea0e711c4d81dd4be7df163c53e83c |     
    i686     |          duma-2.5.21           | NOK | https://autobuild.buildroot.org/results/16685b70cc5563065efc50c269e60a628d4906aa | ORPH
  mips64el   |        e2fsprogs-1.47.4        | NOK | https://autobuild.buildroot.org/results/c71511fde6f111f2da9cf2788e09a5af98ef97a4 | ORPH
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/41daf1d14c362e9ff1a004d9b4900111ff925850 |     
    i686     |           emlog-0.70           | NOK | https://autobuild.buildroot.org/results/a6b47e07ac7973763c6327b044e008d6c50f896a |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/2f3c1145e78f8fb59a316fa5efa56686c92509a7 | ORPH
  mips64el   | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/a2f3b01a50c29836305d54c406338d5c2a3088aa |     
    i686     |          gnupg-1.4.23          | NOK | https://autobuild.buildroot.org/results/c49e69cf39757199497ce712d6efa7d7ff0b9db4 | ORPH
    i686     |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/334f14f6fd9a07c69ac6f3c94d846c2a917c1aa6 |     
    i686     |         haproxy-3.4.9          | NOK | https://autobuild.buildroot.org/results/ff0eb07a63d6a5a54d8e6985298c42fd5e24ac12 |     
    arm      |     host-gcc-final-14.4.0      | NOK | https://autobuild.buildroot.org/results/da54956382c212ca4b779eb31f6d273505a839b5 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/1c432d6f1408fb00b4d726641d211042d0252b49 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/85eb96d93be917e71dfb7ed087c2b4fbbe23900a |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/2ebc40c55dde2fe756570185b5dff3169075dd7e |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/f98ffa173be103aeaf35e06887e3362574fa2139 |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/ffcbe430cdb23e7ddac485534c661f524e3b92ea |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/63eb2b51e020b910655f69f26d6a57e549e202c1 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/2a7fdd70f13d820ec9246ed855f7c72448e0cf74 |     
    i686     |         host-wine-11.0         | NOK | https://autobuild.buildroot.org/results/33cac88641a73475eaa7697436f62b783871fd33 |     
  riscv64    | kmsxx-4d2008f5893a5d6ea2b2b... | NOK | https://autobuild.buildroot.org/results/29c2ace95872cbde505855a77d2b8af92b1da7a0 | ORPH
    arm      |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/5c50446160e5721050fe4f22b00479c269cbc89d | ORPH
powerpc64le  |       libopenssl-3.5.10        | NOK | https://autobuild.buildroot.org/results/e0aebff0245c252cd8af08d7c1944f6c4bae35e3 |     
  mips64el   |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/d86d27c0b172e6141b716271c5e8fcf4ae7f2402 |     
   x86_64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/7d614f9262313c7e895df8018856d65eafecebf2 |     
   x86_64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/7394228279c795b6588ad61a35baadde13efd2ca |     
    arm      | libyuv-4825d9b29eea4dac2460... | NOK | https://autobuild.buildroot.org/results/00859e5634aea34ac7affa4604833faa0b7df99f |     
   x86_64    |          linux-7.3.7           | NOK | https://autobuild.buildroot.org/results/c98a0b13de060d0ea05bb9b8e109b3ef8a8a6b35 | ORPH
microblazeel |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/c8475824b2d0a990a9ddae711473d48d8696b19c | ORPH
   x86_64    |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/13f41e766dcbd44a2d7291336445e8234adfaca8 | ORPH
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/686354ef59d265e02ddb0c9298fb14e0526b483f |     
  aarch64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/ebe6f287a6bfd55e9b6577de28913a110ed05ddf |     
powerpc64le  |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/6cbc341462eb67514bf6e44b50ce0f8d09e63bf5 | ORPH
    arm      |         mbedtls-3.6.7          | NOK | https://autobuild.buildroot.org/results/4ed2ad41489d0dfde22733abd3ae563767b1ef15 |     
  aarch64    |           ne10-1.2.1           | NOK | https://autobuild.buildroot.org/results/6995de0c4dc3d664000d11552ca067213ad89502 |     
powerpc64le  |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/dd47ad875dda526a82bbd25a0f1f78e95378d5a3 | ORPH
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/1402198d4cecf10696d684b16d381bb1d7bffc37 |     
    arm      |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/106770e5f28de3bae344743b57383d132170705b |     
    i686     |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/087360c3fff5ca650333553db668a462e60b1e49 |     
    arm      |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/9b83a70fc83160da40450a76b34225ece773f0d7 | ORPH
    arm      |      python-typer-0.28.0       | NOK | https://autobuild.buildroot.org/results/99662f378a185a16d64ec443ae263fd1a9cffddf |     
  aarch64    | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/1f900dccdf508c6a5c0280da1ad8afe6253b2324 |     
  mips64el   |       resiprocate-1.14.0       | NOK | https://autobuild.buildroot.org/results/66c2ef930d3eaae81f8ab60aa5775a5c5a945176 | ORPH
  mips64el   |     riemann-c-client-2.2.2     | NOK | https://autobuild.buildroot.org/results/c77fefb26c922e9fe027b2158fb588abc23ca8bf | ORPH
powerpc64le  | rtl8189fs-13bbdbc750bfaa37f... | NOK | https://autobuild.buildroot.org/results/6599c43a12128e240b8920c086cce18aac3fd6ab |     
   x86_64    |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/6b14dfe9ce75986cc95e76b7566241ff44acc79e |     
    i686     |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/4e85187da8705ae2be81a7d52e094019932e161f |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/b9c4fb2e5741cca021bc92eff36374d83f96c3b6 | ORPH
  mips64el   |       sema-linux-v4.4.5        | NOK | https://autobuild.buildroot.org/results/ea858b27ffec491c8798ab5768795595af77d983 |     
  aarch64    |         tpm2-tss-4.1.3         | NOK | https://autobuild.buildroot.org/results/392b30eb329be5f92d2b83e756d42e3156e476b5 | ORPH
   x86_64    |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/a7e54635234b5fb552970f0267b1a85f7970f44f | ORPH
  aarch64    | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/7daaa523ea5eeb18df855fea513f595a413596ff |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/e481374764002168e9e93f0edd6eeeb8537d99c7 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c7e23d51957960eb03f0a90c72352eb1fe654aa0 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/d3fada88fde2a004d0435444919bc701cca2a2c9 |     
    mips     |            unknown             | NOK | https://autobuild.buildroot.org/results/c557785b805495996353a58ee4a0cbd0cb48bfb9 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/1cd37508207093d0fa3e9fcae8b78c2788b1677f |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/cbd90a67865a0dc8559b50c2ff674ec19fcbc176 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/940f2078169bc309415192bfefe7202b9ac247f7 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/485dd292c5a9c7c7d057a767c5735bb3c516deb1 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/8736db94ddad2bfe1726db77f21a07269161ce77 |     
    i686     |      usb_modeswitch-2.6.2      | NOK | https://autobuild.buildroot.org/results/42e6acb7854f27cd08e04dd904eaaf625c3c5f68 | ORPH
powerpc64le  |      usb_modeswitch-2.6.2      | NOK | https://autobuild.buildroot.org/results/c2413a51f86f5cfb25987b5811c675f4550fed2f | ORPH
    i686     |      usb_modeswitch-2.6.2      | NOK | https://autobuild.buildroot.org/results/b9ec6da6d86b41f603bff4335ed3ee3e07376133 | ORPH
  aarch64    | ustream-ssl-5a81c108d20e247... | NOK | https://autobuild.buildroot.org/results/87015edda689626a016a037cd16605bbed664f1c | ORPH
   mips64    |           util-linux           | TIM | https://autobuild.buildroot.org/results/c5cf97d9e40371f5300b6a5c46b2cda90be637a8 |     
  mips64el   |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/3b06be4090e8b56cf9832378d8709a60def1ce48 |     
  aarch64    |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/4389933a7da282f999779c86eb52e885136910b7 | ORPH
    i686     |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/bff7e6118f3ee6894a19a7565d59019c9a912a18 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

             librdkafka-2.16.0 | 1 
               tcf-agent-1.8.0 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |       librdkafka-2.16.0        | NOK | https://autobuild.buildroot.org/results/81b267b6704d6d1dedde0a502b0be088adb853c0 |     
microblazeel |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/6a629c4eaaa6011778de1cfcc01f610418833184 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                    ccid-1.5.2 | 1 
    host-mender-artifact-4.4.1 | 1 
                  swipl-10.0.2 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/e3b396237f9591f5db2ba09fee3134e00a19c2f8 | ORPH
   x86_64    |   host-mender-artifact-4.4.1   | NOK | https://autobuild.buildroot.org/results/01aa0099e9ce66f8ab38b8afe6ddd6d797a5461d |     
  mips64el   |          swipl-10.0.2          | NOK | https://autobuild.buildroot.org/results/9d722f75f76db44ca4e2ecefa13e39dd667c1bba |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                    ccid-1.5.2 | 2 
        host-python-lxml-5.3.0 | 2 
                   foot-1.16.2 | 1 
            gdk-pixbuf-2.42.12 | 1 
    host-mender-artifact-4.0.0 | 1 
              host-rust-1.82.0 | 1 
            host-skopeo-1.18.0 | 1 
     libphidget-2.1.9.20190409 | 1 
                  mender-3.5.3 | 1 
                     nvme-1.12 | 1 
package/linux-headers/linux... | 1 
                   perl-5.40.5 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/fe84c273ee4fbda9173f14fb2a2ccd536fbba3aa | ORPH
   arceb     |           ccid-1.5.2           | NOK | https://autobuild.buildroot.org/results/c94fbc11d657edabf31e3c3eac93527214c5f393 | ORPH
powerpc64le  |          foot-1.16.2           | NOK | https://autobuild.buildroot.org/results/540273193c72b1275d0c7781967da4865b22bb88 | ORPH
  riscv64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/21e7c8650922e08b044c6f13dc2fd8856c76b2cc | ORPH
   x86_64    |   host-mender-artifact-4.0.0   | NOK | https://autobuild.buildroot.org/results/be2e9b12bd1054000ae280a7223889892dbb2c3c |     
   x86_64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/b1b611fd5111671b4add1fd31aae5f09264214ac |     
powerpc64le  |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/b2d8d38672f1ca7d13ada164098d46bf217c008a |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/7f8af60dcfea6d878fd8141d0beb724edf51cc2e |     
    i686     |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/9a9747491fb3424881257ed3a0de1576a4a214b4 |     
   x86_64    |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/00a819eb67d625a049ce2869d6075b0cc0c0602f |     
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/3a6ec4a47d974a4211469ee2971b9bd0da4d7f8f |     
    i686     |           nvme-1.12            | NOK | https://autobuild.buildroot.org/results/5acdb25ce36111e76e6972e7ba9ec48c28b2561e | ORPH
    i686     | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/a2781174405974924fd10603e3eea3d0cc906358 |     
  aarch64    |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/c8c66ce703bc48a1d1f8d949edfcbe042d4e1d5f |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/689bc0d721dcec31e4cdb644588265e8233cb940 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
