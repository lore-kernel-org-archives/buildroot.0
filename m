Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4974A606A32D
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 04:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K9j9mAa0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO6cbnlE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 13B3060E86;
	Fri,  4 Dec 2026 04:23:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fdnVPMJWuVD8; Fri,  4 Dec 2026 04:23:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F54060E42
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796358228;
	b=dSW18Xwm6Xg8b0VKKX/qS+VQJdBuqQCHhxcpluZWu3xhuM6qV3ap4LKfPNuFXeqLIkBE
	 588fbp9hubzyOSRiMJcSeSMhVwC4fLUweXsJmGomsPYIWCEfNH8O6SwCVML23usVuPZbM
	 gwIIB9iyOXUIIKWY99ph0aR9qfGr89pS/Cd/gs5GLiYjt8Uo8y7U89V71FmY+MPaOva1y
	 D4CoNSuAdt9+pWqjRp55UBIYs9rjYERKu33tYxm5HRi45pFzkrv2DidwOPhPhydKCuKXb
	 lR4i1C3YSpVPYrP6nxlpfretJlx1Ye77LsA5Q5H9a8t+NCK9xLPbRyo8r2ZwhtXtG3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796358228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=zZJ0wZN0VQt0WmC+2NdVslekhs+7D8wEK3jSoDIr4cY=;
	b=mN0XF8qZL99ZL5d/CQ8c2VL6pN0CDbwRLBGJgaqRJ48LEFIEvggaOvVODM5o4gNWMC9E
	 VneX45G9AEC63adiydUEzvrbg3ikDpcbgi5Rx49CMZbm++2ivKEeXnPQr2yjaSBYvtEXE
	 zY4ieGEkNdsfkKjHzl0cY9aqoXdR+Y45HGdMSbEewZju1c/Lp5+3q/ragdSqhzTu2mMvT
	 EQwIg9wURSXPkp26NV8PASAAbC9BWf/R3d738vhPR9lcVr9ez73pHYrfmd6LR1vkuKnNi
	 8V13ADV2pI6LAtqSc1WR+Xq27LxP9HIWtN2rE4DaA5TTkW5KPavKHaR8bmYBpc6nIzA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796358228;
	bh=zZJ0wZN0VQt0WmC+2NdVslekhs+7D8wEK3jSoDIr4cY=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=K9j9mAa03OmBynqg7tQIoOL9UhjSsPLURjgDGHZeT+s6NEny97U9JcT5JAk5OYOQq
	 86gUu3DGbYHk99Tz4Fod4qLmi24M3Klfgx6fkai+06R/Cbt3SGFrsTkpjPtB4UCzYz
	 Q5JfNZeHWiVywUsbY2ebFxBtGJx3kEr8DmjLixtUrnDBr2qsQsBMEDiDpg2nmtp2ou
	 IFXkdAjnDXEYtAkzpRxUjPeoVTJ0WB7YPmXdTLmTiDTgqcwKdt0eRuLS6CaotT0byp
	 rZ5vvZRt7roO8hgIEt/6vwQumjQYx6BPWtMpTyfffDsS8cY62VDnOohrtYnhBriX0S
	 Ul5XYCfgTn60Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F54060E42;
	Fri,  4 Dec 2026 04:23:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4B1F76B
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 04:23:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9928A845A8
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 04:23:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bTGzMgDzGvsJ for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 04:23:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 38A8A84592
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lO6cbnlE
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 38A8A84592
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 04:23:45 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso3593215e9.3
 for <buildroot@buildroot.org>; Thu, 03 Dec 2026 20:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796358224; x=1796963024; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4J4Z+NE8Qdum79baVEZV9XAwWkWukdERzWlF+KD6Kyw=;
 b=lO6cbnlEw4AxwZQPhF63P7Qo2AfOS6YC99ryy9T6thrSArceiMABUmPOX4f3inTylL
 nY3835FKZHofL/FPvQEpQ9MIPGN9T2dIGnrDBwfXUeLc8nTm6V3UcCxzYNFLzcWvq7qF
 1tkiPYul2w4xN3hzrxGVzSCgGBSsjM3QH0IhNyZX9fUOBrpnlzyGUWZHekiwuLKQd0uE
 2pXTK5W40OMtmi94sPEnQWGUV7wAfNb2OATQPm6mn86eI1Juk3QIlLQUdgBaUuZ0AZg0
 k8sqGGsVw8Me2kwpWq/MxHnwMO75DmnFLSZi8+15ubTSLNyUUbNO85HnRc99Dk08tiZW
 siOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796358224; x=1796963024;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4J4Z+NE8Qdum79baVEZV9XAwWkWukdERzWlF+KD6Kyw=;
 b=k2Exz0wghC0d2S5Fp7aoBVcUixR+o4XiGWAYOYM/rR9vwTBo/kwWnsfbe2cihLpt9k
 BZPqYWmi37tew3sr77JzgcZcwZLXtcU3UBLXn99nHHcYfnbjKWvb8FIHhQghbuJFzUV4
 sRKjNs8/S0MidkRb/bWtXbHe7xVhfbE0FA+KUAC+Lm4UM/em8kwG7tqEhVYgFhDhbSyR
 qI2E28417qOAx0Q4ZjuR9HtvhqCyaPJvM0rrO56OA6E8MF/WZJ9LKLAp4oX1gi0wpSE3
 OR/Ktct4m7YuiA6w+TkK6wV4TXl+xdYm8u+9n3Qt6QVCR6pVgG8SgSpUg/EHkAMavKyI
 0QzQ==
X-Gm-Message-State: APuU4Z+5llLLB4h+SN5rHDYnuB8e0QOUwaHw9bApr+z15Vg6hBcaPc5k
 VADHpT5crys8fF6QBcjFlg9Y2JrEDR/RSb3GQJRTthoHR+3g2CyQylZI6Cx0Dt6X
X-Gm-Gg: AZFdTZcxXgLXcRgC40XeE76inHMrV2Uy7lac2tG82dkutHhatVANbeUyUNdpLmbKh0G
 9xCnKq538eqDphz64FEWfc8RtGSjgODPSrkOaNfWlmaT1oW9Wo9h/Bt+d9U+BIULHGH5exd3ZGC
 rgD/8FeofEjipZlDtIQbbQqeyGBCtdBWeKuBGLNNrnDmlaDRltwQS8YePDm9XUduc6KfJAMLQqa
 mKT9x7oCqWX0N5VZjoGc8bRaue9dabGKziwmipJSEGU6wCjF5AjagNtGU8ETUWKLPTBxg8DEk00
 25SOhlM3nRwseR2eLVSxCH/h16G/PKStPv7TBrb4gdwXDHuoLAG0RkR1CNVWZlD3lUs/6O1XoWo
 FnW9zWHKDNwwG105ulVkw7VVXkHJJuMDU+7vHvlG8NFtDO/gURQ0CiVTs87qxMxEO6FylD8naaK
 rnBGbOgsWuePilYXfXJoJUMLqYVbns/aW96cwFcJCR/Mv3u50Gth2FbyPoBly2L3YEuvmzoGdox
 fq2tAgkuKmRP2mALM5Y6XNd/fdwudmHxsh4sSwxbzYX5duNOV7bb/3u3mgJTZpmwVcDcerujSAg
 w3Wds2Fy6O/peeUUSF+BhvggeItF99rWUeGSSCzlY91Jp3KxhfxMqw==
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id
 5b1f17b1804b1-4bbeb879732mr11867745e9.8.1796358224017; 
 Thu, 03 Dec 2026 20:23:44 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe0030c6fsm137199245e9.2.2026.12.03.20.23.43
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 20:23:43 -0800 (PST)
Message-ID: <6b12404f.2bb6edcb.13d098.4acc@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Fri, 04 Dec 2026 04:23:43 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-03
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

Autobuild statistics for 2026-12-03
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 11  |  9  |  0  | 20  |
  2026.08.x  |  3  |  3  |  0  |  6  |
    master   | 34  | 52  |  0  | 86  |
     next    |  1  |  1  |  0  |  2  |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 8 
             host-libbpf-1.6.2 | 4 
                 xenomai-3.2.5 | 3 
                  chawan-0.5.1 | 2 
                 glibmm-2.76.0 | 2 
            host-mfgtools-0.02 | 2 
          host-xfsprogs-6.19.0 | 2 
                  xxhash-0.8.4 | 2 
                        chawan | 1 
        edk2-edk2-stable202608 | 1 
            gdk-pixbuf-2.42.12 | 1 
gemmlowp-16e8662c34917be006... | 1 
             glibmm2_66-2.66.8 | 1 
            host-go-src-1.27.4 | 1 
libdill-32d0e8b733416208e04... | 1 
               libglib2-2.90.1 | 1 
               libunwind-1.8.3 | 1 
           libwebsockets-5.1.0 | 1 
               madplay-0.15.2b | 1 
                 mdevd-0.1.6.5 | 1 
                    ne10-1.2.1 | 1 
               openldap-2.6.14 | 1 
                   perl-5.42.3 | 1 
python-remi-2022.7.27-37-g1... | 1 
               python3-3.14.10 | 1 
                   qemu-11.0.0 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
                   rsync-3.5.2 | 1 
         s6-linux-init-1.1.2.1 | 1 
                    sbctl-0.18 | 1 
               tcf-agent-1.8.0 | 1 
           uboot-tools-2026.07 | 1 
uclibc-ng-test-132c6134d691... | 1 
               valgrind-3.27.1 | 1 
                    xen-4.22.0 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/22a4b247de074d5b586307a69ef1b207b3a8e3d1 |     
  aarch64    |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/a3f52c6ec78e76f05c1e64cc6ff363ef22b9bbbf |     
   x86_64    |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/cfb6361e6b7ea60c83b891f6d07b80710e940891 |     
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/b303363fb87d26a0454358a24c490077f256bd46 |     
   x86_64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/9cae8e5f3a532c1409d0941c12c04f5d4f787012 | ORPH
    arm      | gemmlowp-16e8662c34917be006... | NOK | https://autobuild.buildroot.org/results/f31814f2528857f19faefb94838ff6899f77b809 |     
  aarch64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/8ca78364fb9ad829e8caaab13fa3498660fd67e6 |     
   x86_64    |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/94453e4f42f4701014125f828eb3a7dcccf0e320 |     
powerpc64le  |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/2fd75aa734240b0a64397f6b8c03a4e31a9fe1d6 |     
    i686     |       host-go-src-1.27.4       | NOK | https://autobuild.buildroot.org/results/834afa38607578943a221e529bb5680fee3b3ad6 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/f75df296446a20372ed19235f3eb97614cb3b6df |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/698c0fa31b65bf96ac32dd05cbb21442c3b7490d |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/e215c33aa29c7a75131a6e58df6232ca2d4b25b7 |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/7f97345362a0b8f36e24f66ca9400fd6e402ed24 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/be4bed8c1d41ba4b954e48f3fdef0833b3c977e2 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/b019e27694413f9a8f6f9a14c02ca4227107182d |     
  aarch64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/b79867b3fae15ebb2b699b7419c1f5eca7470bb0 | ORPH
  aarch64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/510368b0c5ab05e7d996bfb595acf3f631d4d1b7 | ORPH
    i686     | libdill-32d0e8b733416208e04... | NOK | https://autobuild.buildroot.org/results/a0c288acaf5d19c52e3cbb340cda67769a4c25f3 |     
   x86_64    |        libglib2-2.90.1         | NOK | https://autobuild.buildroot.org/results/4378f8a9e491fec536567a9a6a6b18a4c7f98a65 |     
    mips     |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/d0218c28bd77eccf2c6f7f3f9e4ff46c3eabaa60 | ORPH
   x86_64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/f3c81fc9c0e792f3263f24e32cf0d5bd3051d2f1 |     
powerpc64le  |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/91799a1f652af1a3c8aa6f3e79f31b762fc83b73 | ORPH
  mips64el   |         mdevd-0.1.6.5          | NOK | https://autobuild.buildroot.org/results/e91c3bf9e1729389f97c1a8abcc4cc1a658c1de2 |     
  aarch64    |           ne10-1.2.1           | NOK | https://autobuild.buildroot.org/results/73976f13598840b8bd4e266067c6f7f14656a9bd |     
    arm      |        openldap-2.6.14         | NOK | https://autobuild.buildroot.org/results/461aac1ccd7ae2b9e44254eed1d2c375bff357a0 |     
  aarch64    |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/8e395216657eb072ade380b4f74dfaf8d910b7a1 |     
  aarch64    | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/ba6f2a56e66856a21499326143bfec0a76718b55 |     
   x86_64    |        python3-3.14.10         | NOK | https://autobuild.buildroot.org/results/f5f943bdbb7b2ddcdba859c7a9a3d26a0efca994 |     
  aarch64    |          qemu-11.0.0           | NOK | https://autobuild.buildroot.org/results/b6f399e13f65c98b36b51a268f43b67fe3f74bd6 |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/8008fbc421bee58be3e180b118710be2c0fe1f3a |     
powerpc64le  |          rsync-3.5.2           | NOK | https://autobuild.buildroot.org/results/c6b69e8f286ddf68285ab51eb22e97f4bb05ae4b |     
    arm      |     s6-linux-init-1.1.2.1      | NOK | https://autobuild.buildroot.org/results/44b1936aa6655505b660b705a37ee1e3bef27ad6 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/e60bb3d3ecca701b5eb6904430ed003ee2195f81 | ORPH
powerpc64le  |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/e1319ca7d2b92c11695cd0d990efc05c865adc6d |     
    i686     |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/28f47c8437841a73eee41dc64ae36a43d1344bfb | ORPH
   x86_64    | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/1f813d9c798344096e1c2497ffac70aab1a6106f |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/7e62041dcfe661067b2fd1d5f68ca9836bca51d9 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/3f5c64d199851849d76388f764a007e2055ff0cf |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/7dcebc3d078ee56d3b9a748b554c20e4eae4fcfe |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/9af5a43bc2fcc0a256a0c2f44fbdb6a01b4c72bb |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/ce5fd781c956dd649c2dfaef7282b279d423c6f1 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/339613bd43ae27f288f9f7ee2c3ec09b312705aa |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/786f0ba34892bb3e255b37a57aff7d5251e95cb6 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/6b80d4dcf25e37fa0683c5015a4c27759a2f2b5c |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/92e0edc2ba0e58344de89aeb066b77d6aaa1550e | ORPH
   x86_64    |           xen-4.22.0           | NOK | https://autobuild.buildroot.org/results/6548eba3d3ccbe5064ce8fb9242ec8ad344bdfcf |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/3a9603355834f7ae2d2496795139764fe2ce22a2 |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/17ce2e542a184494977637d21c5d88b284d5ccb9 |     
    sh4a     |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/d5d577c3aa380599ad8da7b3f0c2928e101e1eae |     
powerpc64le  |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/664c07ef93862f3ee0929c042adbe4b595def810 | ORPH
  mips64el   |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/a72665c5f44efbd286608ca218ed0634fd9f9a20 | ORPH


Classification of failures by reason for next
---------------------------------------------

python-remi-2022.7.27-37-g1... | 1 


Detail of failures for next
---------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/3f86560dee805fb8937a4a00b2e5497013aa721f |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

               firewalld-2.4.3 | 1 
          linux-5.10.254-cip72 | 1 
                  mender-3.5.3 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |        firewalld-2.4.3         | NOK | https://autobuild.buildroot.org/results/085ba97eb25e4c39a2ca856b94b4acfaff4139be |     
powerpc64le  |      linux-5.10.254-cip72      | NOK | https://autobuild.buildroot.org/results/c14a14f6f0660e1743eda0d12004d5641dd68880 | ORPH
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/a5ad757dce5c09bd14a3607bfe8e4332b3781be7 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

             erofs-utils-1.8.5 | 1 
                   fwupd-2.0.4 | 1 
                  gensio-2.5.5 | 1 
            host-go-src-1.27.4 | 1 
 host-softether-4.30-9700-beta | 1 
              libmodbus-3.1.11 | 1 
              tinyproxy-1.11.2 | 1 
                       unknown | 1 
               valgrind-3.24.0 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |       erofs-utils-1.8.5        | NOK | https://autobuild.buildroot.org/results/5e35aa67162bb6fa7987525d8dfd8126a313a0ed |     
  aarch64    |          fwupd-2.0.4           | NOK | https://autobuild.buildroot.org/results/2ce93c81ca52a34f6a7952e0d4aa91d54282ff4e |     
   arceb     |          gensio-2.5.5          | NOK | https://autobuild.buildroot.org/results/0fd017262ef9e1f2c4ac67915bd629cf85afb580 |     
    i686     |       host-go-src-1.27.4       | NOK | https://autobuild.buildroot.org/results/b8183098754d8eea041738955ed8cd68f098566d |     
    i686     | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/7abd30b8624f820f8dfe275d39de12eb3901664d |     
    i686     |        libmodbus-3.1.11        | NOK | https://autobuild.buildroot.org/results/84ad006163c0bd5aa4222a7a74c54b06146aa7bc |     
   arceb     |        tinyproxy-1.11.2        | NOK | https://autobuild.buildroot.org/results/7e1bd3d5727860513663d3231c3fd11fc4f6d18c | ORPH
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/32389e694ad2f11119fe075049d910838fb5a714 |     
  mips64el   |        valgrind-3.24.0         | NOK | https://autobuild.buildroot.org/results/31dc8aca9327cf5390233dcd2512fa646abe5ae2 | ORPH



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
