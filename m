Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F460606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 04:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q0ktz1E6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qy0VYqyY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E46F5409A4;
	Thu, 10 Dec 2026 04:25:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id glWtzmVDhs47; Thu, 10 Dec 2026 04:25:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 809C640A8A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796876718;
	b=geW8HLmbyuZkUmWo9KkBotsxInily+fbJOGoXEtAVT3iXnUfLiYQvNI1OXamYbIyTApJ
	 +xbuZ/Nb9s0+wSsRxxXREhVb9XIKONpGznVh24LZZdmfqiCexUdi7y3SFuXmBfIOPjhor
	 2iPsvaJqrd3b/jGU+A5f7aZkjYUaCinAZvk4QjaNRKuBxZPjIsd44pOgQoz03tzhrlGM2
	 o9ObPPJwEcb5LvaDACO7lukrNYtBUhThLXf4W9UhfzuihhLfwlSLmf9VvLbn+Uoai3PIr
	 ur7MCKh1dxXHTyR/K25H5iUK3G6dB+Op6b53F+m3tZ1EATmeVdWm6/07BHClwdFvXbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796876718;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=03grtltD0AKOcWbazvTzl/n6lGUlJ/lr8EdYoRvXFxA=;
	b=J5maSLlow8bQrF+AgEb2h65ew9i80oWYhrejlBIYvLTjtP9dgTkn94hqW46IRM5v6cwe
	 etRYas/YYDBf7QCnLq4FfmCxMRvqyhm+2Y6JoiYKR+6ERm3rl0n7g78TbRelflTZiPchb
	 Lt2hdrCx6QvlWDkr2YP/BjEoH27oeoSldNIg+wVCSObsF3f1a99E/c3iidF4kOu7i8qbt
	 YXY/WD88mwTaKxv4JJhV56533UjVD11oh2DP0gruNDmcuCCoD4bcJ8FXB1kWM/G1aNyBC
	 3JD/Pyt6ogKcqXoAYfH3KiHxw/lU/xKpgKumk1XRv9Y17hssskFupyAV0rUjkpAPC9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qy0VYqyY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796876718;
	bh=03grtltD0AKOcWbazvTzl/n6lGUlJ/lr8EdYoRvXFxA=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Q0ktz1E6IylSjUWWoqeUtF02bUDrn7LrlRu6IbPjD9QgoUIt09uvyxOo36W1GVH4P
	 RN+EmxY6/lP0lZb3g6pzZuYVXk6Vv7MaMoAJTfbddBqIicpfFp0b2WUX3dij9WPeeF
	 NbgIWuPi1eqNEcVJ1AdXXK5m0S/ioFYsP6NvdG5doL2qd4BPNJ5kiiGoi+3N/VFiUY
	 PAgXUaC5FsrtUZ6HLtRrtk+z2fJu7jfXFFIJ1WW4Afcn/fZwhE+DWJqzmejle9XP3t
	 bEHO51tIMnqpAA+2Rasv2jKlvlsG+59IC1Uz6YuQuD7KvNy4fVI9fkalIgJiH62j9K
	 Pp9U1f/ZFyj2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 809C640A8A;
	Thu, 10 Dec 2026 04:25:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 41D6C2FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 04:25:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3F0C040B7C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 04:25:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7W7piUwKdPH for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 04:25:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F385409A4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=qy0VYqyY
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F385409A4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 04:25:15 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so175050f8f.3
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 20:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796876713; x=1797481513; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=b4eXn2GUMJiQgSVRdtoFDuS+JhNonKU0lK1SAxinDJg=;
 b=qy0VYqyY8vV9A/5Fe2LnO6LYpvyOAlbDrFLWarJ5cWR8aalocZhYNz9rsDaewa9HgI
 xi1VSGf5NE3yFbag0WR6Zx7KvmBOJqvGK5DW+kGvjPOzndR+KrLLai14I87T13HrbS+B
 s6DIiFLNdFWLqtgqPFKT6WglQKflHzCExIM4kcElvn/oHk2FjvJuqVKA9mjV5CHrERBH
 RZv3riDkxgd38HNdZfqJ9YhVHN6gdq7fx60Ry5Usao6sNr1xH2wsYP2/FTYiUBr5toJN
 YVYDeLt/SW1Ud+f2xgptGAXUFQXLeu2ckTlPGC/Yln1iYVeluqM7rQiFsiV65SJapUsJ
 G8OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796876713; x=1797481513;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=b4eXn2GUMJiQgSVRdtoFDuS+JhNonKU0lK1SAxinDJg=;
 b=bX2laESQcb5wgC6lTCO0i+xDW8KbAR5/FK6xRmX57WZboF68IwD1KH77qQPsbMUTl2
 Wgmn/hgsPU7aKOufjGcDkbAbqTy6+H3g9wv6CoDwjNTbKnq52qONR4M5HtdfcC5VJo0/
 CsKEZCPsw7NUbS/3ktiuSnPkue3mMozdyL2vSqKWxI2ugu4pCPce3EkQdUEgXb+ahzrA
 zhnswCBksfg+eWJXHDSq/3KTo3ic3LfRzY7xhJdRB5sl62h9EtC+fb0s1hGjv/AvgdJD
 eAXTak6d8TimCWWLDDqonRWHKstu4Chssw7lWJCompttGqG2Sy3kzWa704JfHsFHKvGy
 K5NQ==
X-Gm-Message-State: AB4q+uFSnbvYYoT1TFMFGHMP8YswlqiJ0Dncja7m4BPwNFqj0qmISVU1
 3tgNpy/nflTbyoYDmunQAnhW5jLICpzF0Qf2n405un8Ra+8OXuxGQJSrOgolZ4/8
X-Gm-Gg: AZFdTZe1xAMY+oPxsCvhFAe9Mo8lzWyU+HP77xvGQGN50pArOYoRl0aNBFaXQyr+1Aj
 xvXvGTY8iyaoYiYHl4qYK79MzLUkFryaeh7VVPrFV/0NtewymhzGWq30K+xhSLQYOIOWJnIQGhu
 VQc+tN6crB64jnO/Hdya0O39C8j3VieVHJKyfU4JSxHlzO2wq/t+2zX9QpIeo3Kk8hCixXE5Cd/
 XrPWbohHBOMEyOt8G52oUzOLOzRdbwNcWHeScjfRr2+2JUgJqVSqlRd5p7f5j1tK5Lck22uJzxT
 xGM/eg/JlWvZX5Rb3qM8fNGgpgA1bgjEz1D9Tg7lKPFOllaWkjmHQxIZZrUDtfMrhFQ6BW6QQ0b
 RFLoQbRODGgVDgYml/Wm26xsRfyeEhnplbhVSqfxLj0rcOG2GzYPXBTR1XpVK17X4Ns+73+Kks7
 3lTxehhF2zP63TCOib//7OAI3ZT9G6LhRDdH4EM7ivY3ivJTb9WtLerEyubMwFJBL2c8Aq86zL1
 2TCZCko4dC2urZPoZulvhz9GK7z7Xz9mj8fKMNNVv0hJBy8VCaESJfSxRgdsJzH1xzVSdyXRJgx
 lVg4iBP5Lvt30K9cX0otpFBsCtj0Jg0A
X-Received: by 2002:a5d:584d:0:b0:4b6:28a0:2b2c with SMTP id
 ffacd0b85a97d-4e047fecdb6mr8271182f8f.21.1796876713125; 
 Wed, 09 Dec 2026 20:25:13 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671642sm9815896f8f.26.2026.12.09.20.25.12
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 20:25:12 -0800 (PST)
Message-ID: <6b1a29a8.d2f77537.ea54.9865@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Thu, 10 Dec 2026 04:25:12 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-09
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-09
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 10  | 17  |  0  | 27  |
  2026.08.x  |  2  |  5  |  0  |  7  |
  2026.11.x  |  3  |  6  |  0  |  9  |
    master   | 47  | 61  |  0  | 108 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 9 
             host-libbpf-1.6.2 | 4 
             host-rust-1.100.1 | 4 
             dahdi-linux-3.3.0 | 3 
             parsec-tool-0.7.0 | 3 
                   perl-5.44.0 | 3 
                safeclib-3.9.1 | 3 
                  chawan-0.5.2 | 2 
             libxmlsec1-1.3.13 | 2 
                    sbctl-0.18 | 2 
               asterisk-24.0.0 | 1 
             berkeleydb-5.3.28 | 1 
                        chawan | 1 
                  delve-1.22.1 | 1 
             fswebcam-20200725 | 1 
             glibmm2_66-2.66.8 | 1 
               gocryptfs-2.3.2 | 1 
                libglvnd-1.7.0 | 1 
               libunwind-1.8.3 | 1 
           libwebsockets-5.1.0 | 1 
                    lua-ev-1.5 | 1 
         mali-t76x-r5p0-06rel0 | 1 
             open62541-v1.5.10 | 1 
                   openrc-0.56 | 1 
               pulseaudio-17.0 | 1 
python-remi-2022.7.27-37-g1... | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
rtl8192eu-c9314e0d846d2823a... | 1 
                 rtl_433-25.12 | 1 
rtmpdump-6f6bb1353fc84f4cc3... | 1 
                   seatd-0.9.1 | 1 
             sema-linux-v4.4.5 | 1 
uclibc-ng-test-132c6134d691... | 1 
               valgrind-3.27.1 | 1 
            vorbis-tools-1.4.3 | 1 
                    which-2.23 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |        asterisk-24.0.0         | NOK | https://autobuild.buildroot.org/results/1e2b83bece115fb3af4c25ebde5226fef0fb75cd |     
    mips     |       berkeleydb-5.3.28        | NOK | https://autobuild.buildroot.org/results/0c72416e7a572bd5922abef35e125d57dc9e2ba1 | ORPH
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/1b9dd234f2d3aa7b7eca1658432db00588aef481 |     
    i686     |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/f2367417e2113c35af71a50149de17d43cb0326d |     
powerpc64le  |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/b2ce59b65a97b8e95459356ed39280600bdad321 |     
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/d7c7d0a230553d9a1be420e1444738ca2ded31f0 | ORPH
   x86_64    |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/61ce7208b1f23e13f23c9d4e4b8358fa36cf2af7 | ORPH
    i686     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/8861a033df64d27b9f39412f0a065021c59c90f1 | ORPH
    i686     |          delve-1.22.1          | NOK | https://autobuild.buildroot.org/results/2425ef55cd978b1ec7c8c6229ba1544afd8d8871 |     
    i686     |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/f91d6d77e4749963366d8b0a6bd57655c3175b12 |     
powerpc64le  |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/8ad7986b39f72a4ac2804a8cb80685b97236d79c |     
    i686     |        gocryptfs-2.3.2         | NOK | https://autobuild.buildroot.org/results/ecd8c2b37b06580c646e3287cee95ab65b7c8d00 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/8f804887e46da81c4f57b5887f1f40c7b0c31f99 |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/7d2809ad560a0326c3d2bf8e1bac827f08f8bea4 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/778a09657609d3d0f1bbe63997e71555363470f0 |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/c08b3603cefa83181aadf40dc00f682d00ab3489 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/72d29233faff1d2ec83a23e193d56a0ea3fedd69 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/6b4120293027f07ddb15a5a44cc28dd36ac3a47c |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/f78710c0c834b6d443249f0c671b5483d81f5054 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/2fbcd87240e4e13d29217fc9267c96034a827e43 |     
   x86_64    |         libglvnd-1.7.0         | NOK | https://autobuild.buildroot.org/results/cc7be5c08f241c1c2d3c758825f4b17e23fabd27 | ORPH
  mips64el   |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/edf4b246398844913ba30fdbc786b7e7711f1097 | ORPH
    arm      |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/196223f5fac8ad53c3918b0fc8c92f2aad740f6a |     
powerpc64le  |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/b64544af3bdb8f948232f6fee0e80a5728a6abb2 |     
  mips64el   |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/ce30143e5ddc7fe492994a5c0eb16ec7911da980 |     
loongarch64  |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/7c2c7da86b70fcdd37bbb7dd1dc1fc7f4d537a25 |     
    arm      |     mali-t76x-r5p0-06rel0      | NOK | https://autobuild.buildroot.org/results/17a23bcf7234139513991ccf2d9d2ca641a000c9 | ORPH
  mips64el   |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/d9164876b660fc08231f362c5250cd4e7f365b1f | ORPH
    arm      |          openrc-0.56           | NOK | https://autobuild.buildroot.org/results/8b9aace339df704a12d555be78cb4deaff01e07d |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/c2bd07f3243267fee5b5b5bf0aeb97cf2049fa8f |     
    arm      |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/658c57b2fe14c4e49894d79f75c493aeb5bd321c |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/d934462bb33d5c206ea77bc82d97d9520ba90ac9 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/e4f6b7f4b50bb3f176ff7f6febd2a1b9c7434e27 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/49efd3dd77f100901302642a36e5a9636e605b93 |     
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/58562847ae8f8bc875cc5605c308fdae7124c9d0 |     
    arm      |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/7ceba9e107213219368a246a21295a5d48f07809 | ORPH
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/d9750c9e249fbb1b7f964b879879154e3897abb8 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/8efb5c357c052a1e2c3cdf28d5d6ccbed33ddd21 |     
  mips64el   | rtl8192eu-c9314e0d846d2823a... | NOK | https://autobuild.buildroot.org/results/04017e4b8444a01af259d438753243b73aa5d3e7 |     
  aarch64    |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/40dcab2f8429095b61e10405414cbcec0683a421 |     
    i686     | rtmpdump-6f6bb1353fc84f4cc3... | NOK | https://autobuild.buildroot.org/results/a2266f454bc97e33c7586e8fb4145a6f30ed98bb |     
  mips64el   |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/adc7318ac29b003a9c8f91e3583cc091ad75d0ba |     
microblazeel |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/cb3eafb317d4867b2213fb48ecb474fd558905e6 |     
  aarch64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/cd5ce4cea331e8fed4f2a6d697289d27fbac2a2b |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/0199b5a032d1776f8998a648403c187ed6767252 | ORPH
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/8131a794098f8eea6345e037ae92c33e8b4558ee | ORPH
    arm      |          seatd-0.9.1           | NOK | https://autobuild.buildroot.org/results/da2d758c2c228d2605212e1c83452d1160fea380 | ORPH
powerpc64le  |       sema-linux-v4.4.5        | NOK | https://autobuild.buildroot.org/results/39ab5eb337540a0616a8ff9b254d520c6bb26355 |     
  mips64el   | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/f04f4bc6bcdf18e269fa6284f3b997264d17c765 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/440373f998ff5e55579be1108497ba5fc1563117 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/3b91c72c1c4273390c3efca4c8a53adec38fbdcb |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/5f461fc528c5293613f1e77fc0aaaf851917c378 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/8e9c5bb75664dc8d23f16f44b3b2f085f52edb2b |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/54b2b475f67d69086cec693e8174f8e9e37e0293 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/d88d21975750ee2d51f694a22474c83a25b074d6 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/58039e48aa81132ef6c98d1b10735fde54253aba |     
   sparc     |            unknown             | NOK | https://autobuild.buildroot.org/results/8c33a7bd188fbcae40bd8febf611fa53d7523395 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/7df539fe39a3cb9b2ec7cee6e53847501f8b6513 |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/2f5b939b3619d0819c8cc74357c0eb7aa111d077 | ORPH
  mips64el   |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/ae60ef1d3ed1518dcc9904029ce251a0cd2e6e25 | ORPH
  mips64el   |           which-2.23           | NOK | https://autobuild.buildroot.org/results/83ee55e072e7f907980094da2efb0d4ee58d1b24 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                       unknown | 3 
                  dpdk-25.11.4 | 1 
                 mbedtls-3.6.7 | 1 
           oath-toolkit-2.6.14 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |          dpdk-25.11.4          | NOK | https://autobuild.buildroot.org/results/856c4b0f1f6b629500292345ca6ef033de30622c |     
    arm      |         mbedtls-3.6.7          | NOK | https://autobuild.buildroot.org/results/e58b83dad3910eb7a41eda3a14fef206fffb3c6c |     
    arm      |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/683a0a9695e7451aef8b564828d14a036c9f5e21 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/55b82378a358e56e91eedfc0a9a849f1ac749f30 |     
  riscv64    |            unknown             | NOK | https://autobuild.buildroot.org/results/d8e7c65d8944614e37cb95756c153181cf44f101 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/e3468587a13e2cf0767508d996b32711efd48abe |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                  dpdk-25.11.4 | 1 
                  guile-3.0.11 | 1 
              host-rust-1.97.1 | 1 
qt5base-fbed962c3195ab3952f... | 1 
               tcf-agent-1.8.0 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |          dpdk-25.11.4          | NOK | https://autobuild.buildroot.org/results/7d894ff415120f996621600b0e1c477a3a8e7326 |     
    i686     |          guile-3.0.11          | NOK | https://autobuild.buildroot.org/results/c3fa44284496a20fb8850404f37a9d05a98cf2ee |     
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/41c38ca28a1eccc86a221725b5e112280a27c9db |     
    i686     | qt5base-fbed962c3195ab3952f... | NOK | https://autobuild.buildroot.org/results/d56fd516f48e385802dcd6204f22408e12765762 |     
powerpc64le  |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/d7ff634ebe2ab729fb5894c871243586cb34a64b |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                       unknown | 2 
                  bcusdk-0.0.5 | 1 
             dahdi-linux-3.3.0 | 1 
             erofs-utils-1.8.5 | 1 
                freerdp-2.11.8 | 1 
        host-python-lxml-5.3.0 | 1 
            host-skopeo-1.18.0 | 1 
 host-softether-4.30-9700-beta | 1 
                  hwloc-2.11.2 | 1 
                  iozone-3.508 | 1 
     libphidget-2.1.9.20190409 | 1 
                linux-6.12.119 | 1 
package/linux-headers/linux... | 1 
package/wine/wine.mk:347: w... | 1 
                 protobuf-29.3 | 1 
                  stunnel-5.80 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |          bcusdk-0.0.5          | NOK | https://autobuild.buildroot.org/results/6c7c0f444cae7052cce7ef25c97d11626e1f4680 |     
    i686     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/3d4690d0180197c7c71439b41863efe6af715053 | ORPH
  mips64el   |       erofs-utils-1.8.5        | NOK | https://autobuild.buildroot.org/results/13ba16b11c1f6c01855d590f47f0391fc7a79f3a |     
   x86_64    |         freerdp-2.11.8         | NOK | https://autobuild.buildroot.org/results/955022172236c1fa1eab0c04e5d6f34d5cfb38ca | ORPH
  riscv64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/af87d6c83fa718b3a3a2d45dabf30f5306ab2304 |     
powerpc64le  |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/50e03609616bcbb7f4fcea4b7d97ea2d2829449f |     
    i686     | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/4123c3574b8bbf7690e60def9f05a1ec97071d01 |     
   x86_64    |          hwloc-2.11.2          | NOK | https://autobuild.buildroot.org/results/65111199d89168661259122161be6e7b06ef7aab |     
  aarch64    |          iozone-3.508          | NOK | https://autobuild.buildroot.org/results/394a36a9666e2281b3b645825043577d0273324c |     
  aarch64    |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/965b658ec5d6ef561100a0c0fa2be078961bf72d |     
powerpc64le  |         linux-6.12.119         | NOK | https://autobuild.buildroot.org/results/b94cfed75ea36287d9c52d8ae615b9a48ad6e899 | ORPH
powerpc64le  | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/6dcc9327bd77f6611b87e8198bc12c840a8f8372 |     
    i686     | package/wine/wine.mk:347: w... | NOK | https://autobuild.buildroot.org/results/043eea5732610ff7e6d9edda3bc8f5331624091d |     
    m68k     |         protobuf-29.3          | NOK | https://autobuild.buildroot.org/results/1b6fda9acfc637e3324d54f665bbae1c17fb8cd4 |     
   arceb     |          stunnel-5.80          | NOK | https://autobuild.buildroot.org/results/57a273d0712e1285d895a2ceb521463e9e719589 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/28ebb1e64bb987301ea50cf5a93f5e178acc357f |     
    mips     |            unknown             | NOK | https://autobuild.buildroot.org/results/585d157112853bf5e0330f636a84dc910a1e362f |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
