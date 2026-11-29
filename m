Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCFA606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 04:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YxB8DNBM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGhY65/n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8F261405B2;
	Sun, 29 Nov 2026 04:28:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 51wqiY91m_Ig; Sun, 29 Nov 2026 04:28:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 41F51405B4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795926490;
	b=MZlTy6H06HixotPKsWPmvN741rbZp3lXzpl7P1ZCKQ0Ao3+Ask2dG373F/OnmJ3W3SgI
	 RthsOr/0VnUV7g+M7L4PCYgWgI2duIi4Vyeeauu8jhFnSTLHj9sSnDWsaCLiISS1xylLF
	 BZXBZhVfZbuQFO2kn6jIZJnMQP2HhzUUNy9WCxAkx2DEovM1OB6/0yWWpizNUrNUYYgW8
	 TMUAzUXBf7vzj+xSyTX1jdFdb1wDcYlRjXTOf4hNXNmahJpi0IawJbQzhBO2OgWgRsuEi
	 cpx/hQEXTiC9d4sptDg6A3IHRoeAi2Scj68lbVTnBWCHtxQ1xDqpSwcAxOzWknzkwbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795926490;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8Zlx3lY2c8lbRmw/EtV5GhchM+OGGc9rhoUg5zIjkPY=;
	b=mM3kT7QnMuJD7TXTBzqugCsf3T7gSV7//XDskQAp1ZYcUow9M3sn4PsMIgWCYw1seNs6
	 Asbpktu3CoLBxWWEthiSGN4wB7VQYXAUh2VR56vDngvYWdwTnCtUNG/+B9VB6MHYPGZ0k
	 q8uijJX7qh7uB3/eJSjgPJWGhNCO84LWELZ1REp1T5pncyMN8SzWrxfpQfHnT+zYLlA0W
	 NvupfEzsY082JRvcDrHUosGYpr/QeG3SgqdkxcqeMzwEc73EUCxSw24EZiajTcsWvZrU3
	 REiW5hx8rwfD+HaF/feh4d9TfTH2GQ5EyuRuy1sDyJZ0pvXDHXWH8DniQ8He6Ze5ayg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795926490;
	bh=8Zlx3lY2c8lbRmw/EtV5GhchM+OGGc9rhoUg5zIjkPY=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YxB8DNBMRY/RK4r6+kuffWPrAWG/3VbvKenS1jUuVNcbnatwOwz3+PIyuVZp3UG0P
	 WTpT/HfUhyGLl/OShQz8U5k1GctDkM07OUtsSAliIGKamyfitDK/G0hmI10U8D0Bha
	 KmPkYhj9qjHtlIjDqxNan4EXHU9K/SU+KIziJ6gdQStqHAZuc9BPxSEa4bccy3+6Eg
	 uCpw8J2dklLUbGKpqcwn50Oc7eggXDxQ5i9pz0UGDyMC5s+0grvBU9EiCvQsuPU7Pz
	 agbpsYeFf1Lly1TXo3rtNNd/cw4x25RSpoHtJRGWyLxPYapEqERzKCQwNhBwNmswYR
	 UNHVM2Q4R+G1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41F51405B4;
	Sun, 29 Nov 2026 04:28:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CBA0AA11
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 04:28:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B197B60616
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 04:28:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RuURpPUpB3nE for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 04:28:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D1C660612
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IGhY65/n
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3D1C660612
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 04:28:06 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-48e47347279so5667908f8f.1
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 20:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795926485; x=1796531285; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ivCQIZLEZmMruayDxgtymyVH4hyktB+WQ11G65EuIn0=;
 b=IGhY65/nDZzti1hdFvtNtLigOprCzl19uLW7iQ0zEVCrDB+AeST5cxRkVXYuhONyzA
 SV4m4SjTfFjC2RwoYIUgYHlBKHrr97ZyE7RAbiKI5Zvg0NaQ+ACPrX2e/K+Aav7SFMzD
 O9zUQQ9FA9e3I2+LJGpLNi4LLDuUDPz5y8uhfFFC9KD6T8F46Vwr67ZhN2n10COwfVME
 U4YLGZeE8Jw4rIbvaBSgMSGquSymPEweX7R7sXfutUqee6r08t/EAE95lxdjxqvfuTuJ
 1EFfqsi+fglF7kyzf2Sb98QHnPCZdiVIT8+aUS5KVJ6sjYjVnexpBM3g3LbFKpJW60DS
 +Jrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795926485; x=1796531285;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ivCQIZLEZmMruayDxgtymyVH4hyktB+WQ11G65EuIn0=;
 b=vp3mdDhYPjSKNR8pYQUAjUKpVaKBNXdcLQojx/B39zgSrbjISl1DqDGKmiOU2whm01
 mgZ26SIE3Ly43zaoA4alKuh4oB6tK2B4xI4eVLJUOkJH36Ls4WygHP83g0KX8sVTBpku
 sSZoA+/rD0sVHnvfvBhrmhkyeLVMYNs+L6o4CwmJDXSD1ns6e5k88ezkCzTym2x78S5x
 deqEB4akqECB1XHuGaqp58F5I8A3JbdybzmWaz13ITV7ImgI+9gB5qkG9PhNMZRJgw2x
 jFFKtPQHZjlJBbiZXiWKHghJih+2ilPRHc8wzShiu5gBrqqWX73rbAAjQ6Pv887GbeA0
 zNFA==
X-Gm-Message-State: APuU4Z+u7DdHU+ElInjqlvF+hBorZ6NnceesTm06a0iGWfTSy0WBL73X
 5NHIGtY/fPJnCACDVGJFVzUm6TeJWFjDMrPnPuBC2fvjEQ2DNOGrfdMmOepbj8pS
X-Gm-Gg: AZFdTZde0juv6UmGh0tOVspLlrbvWCZFJFOEnVmeEkCVMnyYPVtPR7JEEG1EXcMULmE
 IQPyd7iQmppvxo1ryfmvZhhBcm7w4wYsIzLNqS7K0cqL4YU2rQ9f1WUGxgFi+jgYcGWlUXEj/Ah
 AMO+uB2Dfs8cyOpY/5mZGrx/uF579ArfwzHvJJMY2LPM3w+Vl/rooVYw1hfJdHQbmKfuIuFKIVu
 YWn7kYIivcCBfQMiUYa+LyPLxc/04YKyTPAeD3gBtd8q87dcnjRleaoiyR1/WlmhVNQd6dQObou
 0NG21a3+Gyz8KcD7PD5NZDj/bwwbQCtRCQBRm/DXtrGZK5YdTN47j0YCZKIkY9e6xHxS9ehYipU
 K6Vy/Dykggd3y2oXRUdF3t5FqGEGWuVcGDGtUCIO2JLkjb0wKNeVhCacV/rfZGefZaVs/9kZ1Bj
 L7948hvD50Cvg78MptBQTmLtd1J4j48x8AgCHFOQn8jgUOkN4K06luu651neJ23V4wMRD2znP6i
 Dp0+RRvHWhtVQgQPiFqS0pa1XiDnrINffxGA/dYlQD56Hgshg2YiBO+c2bYjUqWnXWunjP5cbtd
 UT6JZs5seXKiFSvCPsnuWJjC3VagqaEb
X-Received: by 2002:a05:6000:4b1e:b0:493:2eb8:e7fb with SMTP id
 ffacd0b85a97d-4abb6930039mr51113376f8f.41.1795926484641; 
 Sat, 28 Nov 2026 20:28:04 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b8e564e39asm22565834f8f.57.2026.11.28.20.28.03
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 20:28:04 -0800 (PST)
Message-ID: <6b0ba9d4.5aca4ead.21b531.105a@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sun, 29 Nov 2026 04:28:03 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-11-28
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-11-28
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  1  |  3  |  0  |  4  |
  2026.08.x  |  0  |  1  |  0  |  1  |
    master   | 22  | 39  |  1  | 62  |
     next    |  0  |  1  |  0  |  1  |

Classification of failures by reason for master
-----------------------------------------------

                    attr-2.6.0 | 3 
    host-mender-artifact-4.4.2 | 3 
raw2rgbpnm-f28b903ca63b4c22... | 3 
                  chawan-0.5.1 | 2 
             host-libbpf-1.6.2 | 2 
            host-mfgtools-0.02 | 2 
                    ne10-1.2.1 | 2 
             open62541-v1.5.10 | 2 
uclibc-ng-test-132c6134d691... | 2 
                       unknown | 2 
                   bird-2.15.1 | 1 
             dahdi-linux-3.3.0 | 1 
              e2fsprogs-1.47.4 | 1 
              fstrcmp-0.7.D001 | 1 
             fswebcam-20200725 | 1 
                 glibmm-2.76.0 | 1 
             glibmm2_66-2.66.8 | 1 
 ibm-sw-tpm2-rev183-2026-08-26 | 1 
            libnetconf2-3.7.10 | 1 
                    libopenssl | 1 
               linux-pam-1.7.2 | 1 
                    lua-ev-1.5 | 1 
            optee-client-4.9.0 | 1 
             parsec-tool-0.7.0 | 1 
                   perl-5.42.3 | 1 
                   s6-2.13.1.0 | 1 
                    sbctl-0.18 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |           attr-2.6.0           | NOK | https://autobuild.buildroot.org/results/414c1a09916816ae5a8e7ff828ac9bc7c46ad052 |     
powerpc64le  |           attr-2.6.0           | NOK | https://autobuild.buildroot.org/results/b19a8fafd516e46eca51fd5d2f6228c403007b9f |     
  aarch64    |           attr-2.6.0           | NOK | https://autobuild.buildroot.org/results/a408eae8cf914ab6727d5ef31a75151ceffe74da |     
   x86_64    |          bird-2.15.1           | NOK | https://autobuild.buildroot.org/results/e2ddec41eb84b28a8e744997acc367a07f784782 |     
  mips64el   |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/22d760272000370546352455bc81c38ceff62786 |     
 aarch64_be  |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/e2a17aa88fea678873887c20676b1918c90a0804 |     
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/995c3bdf5cc3d9478b2fb82560e437b4cc9a69e9 | ORPH
  aarch64    |        e2fsprogs-1.47.4        | NOK | https://autobuild.buildroot.org/results/60412e4fb809c1656ee9f580a484f996997e6998 | ORPH
    arm      |        fstrcmp-0.7.D001        | NOK | https://autobuild.buildroot.org/results/f39a5b5d1eb3b68e159835af99c11d72c0b14635 |     
  mips64el   |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/4845db359b90fa021dbc7b7e899e821574e97d30 |     
    i686     |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/354f9f6d19b66dbd66b8b5cafd34089945cc9dbc |     
  aarch64    |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/55a96eeb7b15ca2ba8d7d8cf3e3205e15639f7bd |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/c4a19f5de32fcfbb8d3d406d8b0ed41e0acff9e7 |     
 aarch64_be  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/c375920bde40b20ee9d97a6a06436cc5fc6c6286 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/eef98eb9d28512b63416b7773adb4a6bd1692185 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/730ed2dc8fdb15b6884b9caf6017ebfb31def962 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/604880bce2cb0fad876f69c0d6632572479b6d01 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/a9481b06b92692c31455edd2f2174c3e7594ef52 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/e1a05312d67d1b63a622f15cccbbdb2a2c8d89fa |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/54a88e3f95a9ef81728e1a58f27a01e72be457a8 |     
    i686     |       libnetconf2-3.7.10       | NOK | https://autobuild.buildroot.org/results/50745198cb8d454a875d0662340627ef435d1bd1 |     
  mips64el   |           libopenssl           | TIM | https://autobuild.buildroot.org/results/ef89d50b27672ce7eb5aba60640fe4b89b26f234 |     
   x86_64    |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/228753cef429ea0176494dbbd93867cf993c5d82 | ORPH
  aarch64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/6132b9db9edf17896c7db2b2082670b5bf517fa8 |     
  aarch64    |           ne10-1.2.1           | NOK | https://autobuild.buildroot.org/results/789eb7e7d4386f3a10d453dc15cb54276610901b |     
  aarch64    |           ne10-1.2.1           | NOK | https://autobuild.buildroot.org/results/bf47cc5f8b512aceb7cac8ce4ebf585f9748d10b |     
  mips64el   |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/553f479382c72c1df640577024f4e8e80145996e | ORPH
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/84122b1ccfdb64111a0026f891a9ed1afea4f48e | ORPH
   x86_64    |       optee-client-4.9.0       | NOK | https://autobuild.buildroot.org/results/a70f8a388f31a3cb00df75500b74994d69906ff1 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/2e13d8cbbffb74218aacfd334cc161d26115265d |     
powerpc64le  |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/b9a2a5937eb9cab66de9c0979ef9b747785213a2 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/733eaefdca4f9f3553c8e23c9fede9fc1d033921 |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/08a7c568fd08a7d0fb00e404ecd6cd9d6c843b84 |     
  mips64el   | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/24e2aab2b831e6bf4906dea96833431991557f02 |     
    arm      |          s6-2.13.1.0           | NOK | https://autobuild.buildroot.org/results/f909fb75ffd1786e663af24f0068f8d4d55f0aa7 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/0a2ce9f3a8e26bfdab73672564c635ab5ad4506c | ORPH
powerpc64le  | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/19d737b88cb6392aa13d3b39ad0faacf46fb63aa |     
  mips64el   | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/8c001d080dfdec3fd91c0f0779e4e5bbc653bdcb |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/121d96d2535dd40552e9814ef5012801ddaffcfd |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/a772ef3b6b1195d98ede737e58070489bbfcd0ca |     


Classification of failures by reason for next
---------------------------------------------

                 xenomai-3.2.5 | 1 


Detail of failures for next
---------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/99b2f7c4ca2136b7c6960e9839a8958d52d6c5d5 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

            igd2-for-linux-2.2 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   armeb     |       igd2-for-linux-2.2       | NOK | https://autobuild.buildroot.org/results/6bd626d15f82da5d128e861cefd1f99655e998f3 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                freerdp-2.11.8 | 1 
              host-rust-1.82.0 | 1 
                lesstif-0.95.2 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  sparc64    |         freerdp-2.11.8         | NOK | https://autobuild.buildroot.org/results/05dce5091dc58627fd1229b8fde5a849902eca41 | ORPH
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/53806ab3b6f7c42e3a478728496a0fd028c8cb2e |     
powerpc64le  |         lesstif-0.95.2         | NOK | https://autobuild.buildroot.org/results/9c20275525518fe17a16af81bbfac1efd91f918b |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
