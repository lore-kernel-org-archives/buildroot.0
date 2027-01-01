Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0563B606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 04:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MCMp7SLm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v07r3HOc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4B6280BBD;
	Fri,  1 Jan 2027 04:28:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PZdX-RfwhhRo; Fri,  1 Jan 2027 04:28:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3577580BAA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798777717;
	b=Jc9bcp1T68RfaNL44w1A2SiqucU2ZGgNqpR0hmJBO9aATb0EXcSiR3tyBFZOca8EYR7e
	 wTSYS5Y/IXbrJnmK4PBG1oi8t2TLUvw3mzWzf9y28UeL3fqg2iGU2AD7AMV8Cdpt7LyYo
	 UIr+OPC/5vrwWhbuCKQdh2yQKIVGVe/wkylY4VIYwwKVNQgwgjFGZHiTm5S4SkiqxMCCR
	 vNcmZ/ma791NKQqwjfi6nk5DlEMf8wh2Z562pLyvgki0OmxWf9rt9QX0GayQZpwB+En0k
	 QSUfqiyd++foOyWoIPW5RXfrMIkdovuTKywa0Ix+gnicS7YC9fVlmAnaRmsTmaJfEZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798777717;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Mim922Zsq7G5Jb95Kv2nMk6W6Y/uWZMcSW+VDqxyeyU=;
	b=Z2qqf74dL4JCEY9DXULlMSkBWPrZJ/xnqhjinFQ/i/9aHPy2mUuzknHa0cE1lD1gS2vY
	 TpL0fx/Xy758z1EE1RS40idRpluNmaTz5mbLGz0tWSHFYe5UxtN3nJgqpRFYUWFM2dbVZ
	 m8phXn3Xah+VFB2Oypx3dtcbGZi+YzoM1bHuwuQM9QIgKOG1+MRPtL4wNU6omYNbB3IWi
	 thn+OiMgpZgiPISp5Z9rSH9j358Ez7SW8k0/rs48U++cS5L5wCuWo9Fxfu1pOp0JBHpyP
	 hswVDa4Vye3t8h5+pPJowLIa4tcMlop08ECXZcYifjypRoudnMor2Wa2JnzD82YI33g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798777717;
	bh=Mim922Zsq7G5Jb95Kv2nMk6W6Y/uWZMcSW+VDqxyeyU=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MCMp7SLm38McUmCu5NzZIlPjDnBTwZxDzL7jAVnJfQ8Ahabfoj+8R+K6HGi+uQ6zW
	 3erC/B/PXvLEVHOvzU1/5we4go/4Iyj+cGoiebVeOW5xw265Z3RpcJTd+w147KLL5K
	 pZ23FasVwsBN27s2b/8KrUBi1x6aop52MJIFyrng1iu8vuaYHOm5HErBBfiDO3FlSn
	 B/db8SD7jwlpgjlVvzVHHrf5uJpbrjRUsci1pl78fk7KxGkR7pOwCI7AFnIEv3TN0l
	 TJuT0+oQdlF4c6iDuGYn3ZxasVIJjaNeDOx4CdWUYthOYA2lay7aIz6Rvyf8+ODdj0
	 kh/5uYV9wrk/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3577580BAA;
	Fri,  1 Jan 2027 04:28:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E563137B
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 04:28:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 16485606BF
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 04:28:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qLrgT2tMF5fl for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 04:28:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 21CBD60698
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=v07r3HOc
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 21CBD60698
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 04:28:32 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso6164481f8f.3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 20:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798777711; x=1799382511; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jO2Rx9YL5xV4JHlQHPCh5MCBGAflf6bUFsj/WjNYsMQ=;
 b=v07r3HOcKY+SNZ25aaqZGC8g5vJe8oqaIiHrA45oY7nOKAYS2FTxvuq/TsbbOJmI9c
 sph9ha6CPfpKWxJHI8DS30sBJh12V+ijMBW5xTFRgnPBiygC2v3hjXxRzZfgQq/229zM
 zPtYABjqiLAMeTwxhhGVlM0fZsT2qMKBqASJOk0TfwAz1QpRVIZyPG/Zk0k21fuLg8N+
 Looj/FdqR66ysH9bWoddjYu27FHeqSHd/au37CMK9Lwr6+WtpjGGYMbkXEwjl9eWry63
 yYc9+78oXAlwcJjhM9n6oSAnSJtvjXNz7ZaEzczqJB337i4uOdRTfl13ceUvtTdx4LSg
 VAXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798777711; x=1799382511;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jO2Rx9YL5xV4JHlQHPCh5MCBGAflf6bUFsj/WjNYsMQ=;
 b=IkHo4eFNwQ5jWBUcAhwcmLo4SMg57jNsnbPUrnZxu7C+ITFAYX7NXg+pY2pQgNMzf0
 iZAIacBD+eUaDrSeaRq7EIwu9tcacJsnlEVe49w9GlqddnSFa3D8RRjwmV7ZAPiDMToO
 6R1s0zACqjyZrO5dMxQmAzkrBDZKe7DEHA9843wOamENc/F2Pdk5m4qV2M2GDgVzuVmQ
 IEvGS1ZdV/R0R9LE19hixSS4kIJ8sUQ2oD7WQGxgSpb6lYpfFyByP3UNu5Zowv8PB5fy
 INue6bJ7WOwU651DoJXzsC3wVLdQ95wvv8ztOehvXQOSZO96OgcaT/M/PtIRRPMHid81
 CpPQ==
X-Gm-Message-State: AB4q+uEGh2kTBs5BXstFx5HArTF7vfWH+XJ9z+G00r4iRwn+mJFEg/Ao
 83X63CIxzd8OeeZKkvOCC/6mmz4EXDdMmAaPcxTXhUP6FsvbFRKB5w8nkOb4fMrO
X-Gm-Gg: AZFdTZeKzyMGs9t04/Pd4oWGaE7YWytbl0qKOr7JLRuTGEWn8oykT5G5XaxSoI8O7YN
 /yZ0e+/dybEUwUrVVcuWMxyIFOVm6A1Xecdz7J8H9skBHnZXGYoUK33u9sDVzXpQNh8zbQ9T+kE
 Cz4SEk14jw/LQB95eRWRJTihGF69l2aXhOQojubMUzqm7tSnZksiGaG36nre6iA3QV3vtMJNlJC
 a1G6vH1mvQgXphnqrQJ2LO56Md1S75fplbeStt++7VbARj6SIhLTmI9+r4b1M1Mw5q3d/oqnmZF
 eXveSPofbasqDiWEa4/ucS0rYKf+UBpV/IKiRwGPuhBectYnjGu1LMHz+dM89ScKXBD4nJCoBuT
 ADGnnigi5QHzQassO81ltmK/gGCIW9A4zngisn+u5kPsuTH8X4JQ0raFbkiWBbB4cu3sGDGIfjf
 GdEKYRASrMDZ4jtgK6rngathyg5hntY0tXZRiOXEQNX/UKBrdCmEJLkN6TAOQfuSBk3JZVEclw/
 YIb/96OJF/l8ENIY1RX0BNdBSCzAJE5pXCeve5pR/yFX+0q1lgF/XVAyw0LgMkamVnpAuicIY7M
 VYYK0hjugadH0pM/QW4j0vToBAkCGM+cDwzVvvG75IPKaGSBN2mcZg==
X-Received: by 2002:a5d:5d10:0:b0:4f1:5659:e75f with SMTP id
 ffacd0b85a97d-4f15659e93amr37177593f8f.15.1798777710398; 
 Thu, 31 Dec 2026 20:28:30 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm59762584f8f.41.2026.12.31.20.28.29
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 20:28:30 -0800 (PST)
Message-ID: <6b372b6e.53e300fb.33490f.251b@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Fri, 01 Jan 2027 04:28:29 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-31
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
X-Spam-Status: No, score=-0.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-31
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  8  | 16  |  0  | 24  |
  2026.08.x  |  6  |  3  |  0  |  9  |
  2026.11.x  |  3  |  6  |  0  |  9  |
    master   | 72  | 228 |  1  | 301 |

Classification of failures by reason for master
-----------------------------------------------

           at-spi2-core-2.62.1 | 29
                       unknown | 24
                 libmad-0.16.5 | 16
        python-automat-25.4.16 | 8 
                host-odb-2.4.0 | 6 
                     crun-1.24 | 5 
             parsec-tool-0.7.0 | 5 
                   perl-5.44.0 | 5 
                 rtptools-1.22 | 5 
                  xxhash-0.8.4 | 5 
            gdk-pixbuf-2.42.12 | 4 
       host-gcc-initial-15.3.0 | 4 
             host-libbpf-1.6.2 | 4 
                    atf-0.27.1 | 3 
         cloudflared-2026.10.4 | 3 
                libressl-4.4.1 | 3 
               linux-pam-1.7.4 | 3 
        python-executing-2.3.0 | 3 
          python-grpclib-0.4.9 | 3 
        python-mwclient-0.11.0 | 3 
                 uclibc-1.0.61 | 3 
                     acl-2.4.0 | 2 
                        chawan | 2 
                  fwupd-2.1.10 | 2 
    host-mender-artifact-4.4.2 | 2 
            host-mfgtools-0.02 | 2 
          host-xfsprogs-6.19.0 | 2 
 ibm-sw-tpm2-rev183-2026-08-26 | 2 
libesmtp-v1.1.0-14-g335ee8d... | 2 
           libwebsockets-5.1.0 | 2 
             open62541-v1.5.10 | 2 
                     php-8.6.1 | 2 
          python-pycares-5.2.1 | 2 
                python3-3.15.3 | 2 
rtl8189fs-13bbdbc750bfaa37f... | 2 
                   seatd-0.9.3 | 2 
       sp-oops-extract-0.0.7-1 | 2 
           uboot-tools-2026.07 | 2 
x264-0480cb05fa188d37ae87e8... | 2 
           xtables-addons-3.24 | 2 
               acpica-20260930 | 1 
               aircrack-ng-1.7 | 1 
             batman-adv-2025.4 | 1 
                bpftool-v7.5.0 | 1 
              containerd-2.3.7 | 1 
cpuinfo-8a1772a0c5c447df2d1... | 1 
             dahdi-linux-3.4.0 | 1 
              e2fsprogs-1.47.4 | 1 
                  exim-4.100.3 | 1 
              fastfetch-2.73.1 | 1 
firmware-utils-c42a3bc53da8... | 1 
              fluent-bit-5.2.0 | 1 
fs/jffs2/jffs2.mk:71: /home... | 1 
fs/jffs2/jffs2.mk:71: /home... | 1 
             fswebcam-20200725 | 1 
gcnano-binaries-7c181cacf89... | 1 
glibc-2.44-101-g30ff431b19f... | 1 
              gst1-shark-0.9.1 | 1 
                 highway-1.3.0 | 1 
              host-cmake-4.4.4 | 1 
       host-gcc-initial-16.2.0 | 1 
host-google-breakpad-f49c2f... | 1 
       host-nodejs-src-22.23.5 | 1 
         host-sigsum-go-v1.0.0 | 1 
         host-ti-cgt-pru-2.3.3 | 1 
                hostapd-2.12.2 | 1 
kismet-52bcb902e36b2df1562c... | 1 
               libglib2-2.90.2 | 1 
                    libopenssl | 1 
             libopenssl-3.5.10 | 1 
                libupnpp-1.0.3 | 1 
                linux-5.10.276 | 1 
                  linux-7.3.11 | 1 
                   llvm-23.1.8 | 1 
        ltp-testsuite-20260930 | 1 
                    lua-ev-1.5 | 1 
                     lxc-6.0.6 | 1 
          ncurses-6.6-20251231 | 1 
            nodejs-src-22.23.5 | 1 
        python-reedsolo-2.0.13 | 1 
python-remi-2022.7.27-37-g1... | 1 
                 rtl_433-25.12 | 1 
                 systemd-262.2 | 1 
             tailscale-1.106.4 | 1 
        tensorflow-lite-2.11.0 | 1 
            tpm2-pkcs11-1.10.1 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/a0647dbeff1bcbc02a9a07a645c5d74040f85b30 |     
    i686     |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/b6dcdbf78fe60fe766a35cad2383c566cc05e0fb |     
powerpc64le  |        acpica-20260930         | NOK | https://autobuild.buildroot.org/results/3d4ffaea9566fbd217d9787c219914a4fb35939c | ORPH
    i686     |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/a303275138af78f0b5ccfabe7c91fad311eb93ad |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/3c5a12331e7e8315d4ddf1afa2bdca4b3ec9db8c |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/0d43cd1ae660598f540514eb37ae350655cbca0d |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/4a39ddce42c530349446a55a2f7c3db48df9caa1 |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/ccc24123b551d9b569e7fdc5bb16f06f9b45ab17 |     
    arm      |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/d6f9716ec77f2b32f617d4556390acc77c9da83d |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/b907a1feaa343cb9b16092cede65d3780c4392db |     
  aarch64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/dbd9dbc93f099f993b6897608502d9b16c3769b5 |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/2e955a66591fd36855032dca0d1773a71cf6ff68 |     
  powerpc    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/f8d04521651682c28a7fa582d52193e9f18c0550 |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/41b7591106a93ff76530dd2960944d1e794d7cb9 |     
    arm      |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/e5cad99203c0043104e7b7a98c2297322bedcab1 |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/dccbc874fea06c488dd653a4c328b716916fa7e9 |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/9bc121be0030a49013e4206b1dbd83e885f50713 |     
  aarch64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/27cdbc5ec2854fd3a4c5baa39812b38a68c04586 |     
  aarch64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/f4b928cbbee043a91127cc502a6f6d7b9cef6d56 |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/918b192a4096154b62e9ec738c037f6d68e244c8 |     
    i686     |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/a816c6e780ec462028e6e91567b0607580b14649 |     
  mips64el   |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/06e5725045a3ffd5cbf91a6ac45462bbed143868 |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/a470db0e4334e7911db49b94a4e3fff36c2b4a76 |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/b4b9d308576520de3d2509994a9bdf4b20a1ae46 |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/aa84e10fe3280284799a24760cf2e3533ed6bee7 |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/72dc1da4e7722c255656377ed7f03830c3038acb |     
  aarch64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/2fcfed8fd4f9e58fce38e058f058ca4be15572cb |     
powerpc64le  |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/4f70e85c0cd95d3e5501d4c98e235465c7a21f7b |     
  mips64el   |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/c0875a41690a129791f6d040d535779b8efa1b1d |     
  aarch64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/23d726377c843842e7f8b2180f53e0c9e29887d6 |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/16e1606ee69d054172be37580f1441c3d8b1243f |     
   x86_64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/beddc908a45669d31f986b36773e33886dc43fd5 |     
  aarch64    |      at-spi2-core-2.62.1       | NOK | https://autobuild.buildroot.org/results/bdcf97c01e5903a261372358d45ee3c88c1859f3 |     
  aarch64    |           atf-0.27.1           | NOK | https://autobuild.buildroot.org/results/ac5f49807c73a5681725397c6d8688e80bd72f5a |     
  aarch64    |           atf-0.27.1           | NOK | https://autobuild.buildroot.org/results/13f588ee30e501f34fbb99ee47f49b9227a25d50 |     
    arm      |           atf-0.27.1           | NOK | https://autobuild.buildroot.org/results/16ec860d67217153cde5f157e302c1af19deb8c5 |     
    i686     |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/7e2d762438e7cd9c342f4bbed0748849ec4c8596 |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/72675145b0b93d4627470d4beaa66d4d92085915 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/305c68132a71815551cf3f868497712adf354701 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/3b915ee2e8e256ab5f03e5e310832b399914b02a |     
    arm      |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/a8e404509970ba55230dc56e6dc869adfdfacc3f |     
    i686     |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/bbebe37f61a1c0b86a04bb81bce396739b8a3cdc |     
    i686     |     cloudflared-2026.10.4      | NOK | https://autobuild.buildroot.org/results/740e8c2d8a73c8a50d94f9853bdfb366a11dea2b |     
    i686     |        containerd-2.3.7        | NOK | https://autobuild.buildroot.org/results/b7a09b0a9af3a154d26fbc2e14f5461da31bfb93 |     
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/b1784d119369f99766687af20f3b7237df16d364 |     
    i686     |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/3c3d688c8585396cf50461557459dc103bf24b91 |     
   x86_64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/519cc2c33aa708bee51b8ead800f8ab91e4f77d8 |     
  mips64el   |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/549df7733405aee48c16a67a07a31e32c9dafa0a |     
   x86_64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/6a27a8322d9e6c58326afdd7f11c6213f2a0434d |     
   x86_64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/041a27cd5138d2e70adfd53a61e13fd7f192c917 |     
   x86_64    |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/b1435f1aaff1938cf7d32d558c64ca1ed7dbba1d | ORPH
  mips64el   |        e2fsprogs-1.47.4        | NOK | https://autobuild.buildroot.org/results/80ba5d8ddaf2c986f29a06ddc8a305851f20add0 | ORPH
powerpc64le  |          exim-4.100.3          | NOK | https://autobuild.buildroot.org/results/12c47e7dccf33dd368c62d0a025d45c0b29b6403 |     
    arm      |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/953dd7d79fc85de07d2d71ef6037deba51b4b80b |     
  mips64el   | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/7f22599508e18c994cda8531d3713c6fc42f6075 |     
  aarch64    |        fluent-bit-5.2.0        | NOK | https://autobuild.buildroot.org/results/0e9e8e1301be0aefa79cfbb4ed604565b684fa48 |     
  aarch64    | fs/jffs2/jffs2.mk:71: /home... | NOK | https://autobuild.buildroot.org/results/0b59cef568aa09d002982607778fb08dc0f49056 |     
powerpc64le  | fs/jffs2/jffs2.mk:71: /home... | NOK | https://autobuild.buildroot.org/results/02f687a7470d579b96a4f1fe3ca5ceabb91293ae |     
powerpc64le  |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/5d08b1e4fc610853dd5a6a10b29e1695f650d16f |     
  mips64el   |          fwupd-2.1.10          | NOK | https://autobuild.buildroot.org/results/8f1be5fbeee9988ea894098c8a9629fab6140217 |     
    arm      |          fwupd-2.1.10          | NOK | https://autobuild.buildroot.org/results/a98bbc7d8448d1ab6e0742f2c1dd37193b110e63 |     
  aarch64    | gcnano-binaries-7c181cacf89... | NOK | https://autobuild.buildroot.org/results/727b3415bf5d0644555d0e8fc6b08de9c1a0ab01 |     
   x86_64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/e72a3bebddcb9cf9a23aac4f2338c720eb1e20bb | ORPH
    i686     |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/de8c32465392dc3bb6ecc123b4e34d8f152da363 | ORPH
    arm      |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/5648cd8298d48ad1cc54b52975de55348b71db1a | ORPH
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/d2b94d909287c8528131ee9583921bf866928957 | ORPH
    hppa     | glibc-2.44-101-g30ff431b19f... | NOK | https://autobuild.buildroot.org/results/2e3178bd204422cb8a93b9eb47d25c8bf4dfc665 |     
  aarch64    |        gst1-shark-0.9.1        | NOK | https://autobuild.buildroot.org/results/fe68c8a1328137e48e595440d38c63c33f586ee3 |     
    arm      |         highway-1.3.0          | NOK | https://autobuild.buildroot.org/results/2e034e08cda2ea1c78e2a1bef8b2d40d83950d7c |     
   x86_64    |        host-cmake-4.4.4        | NOK | https://autobuild.buildroot.org/results/ed68591b77d4e066f70cf6c4abe9d94a7351a835 |     
    arm      |    host-gcc-initial-15.3.0     | NOK | https://autobuild.buildroot.org/results/4b48e95825ed13b71e885072b770ecc4d1f41cf2 |     
    arm      |    host-gcc-initial-15.3.0     | NOK | https://autobuild.buildroot.org/results/ebd61a84e166ee8d16264ab9abc148d2f7fc288b |     
  mips64el   |    host-gcc-initial-15.3.0     | NOK | https://autobuild.buildroot.org/results/1e05e81de846c060fb7b5a72447e90e3af6ea242 |     
  aarch64    |    host-gcc-initial-15.3.0     | NOK | https://autobuild.buildroot.org/results/643b9756a22b39522d0f5f0ce22b774b71271e3c |     
  aarch64    |    host-gcc-initial-16.2.0     | NOK | https://autobuild.buildroot.org/results/41ba1886a11deeb73807caa0ef5cb5fe043bb1b1 |     
    i686     | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/38b2e101255651db267f73d03fba535d3d5c2b26 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/e652ba75a41ef790e4149976b919847cb5d4088a |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/f79942e8e70dfabd26f85e322f5750b81e72c8b2 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/16f3b661910ace7aee82c1005ab69ad986f620f3 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/06deb4580582c512810d35acca7dc3d541690fd5 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/785e6586858bc23e1b845ab2c93761a6ea893839 |     
    arm      |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/f4b3ebaa86cb5fa501a95bc536606c4902c5639f |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/f807c565adb29fa2df9f25280df7e820c4ede980 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/f49ae23c006d2752c7517f1d9cbf965c87e73cf3 |     
    arm      |    host-nodejs-src-22.23.5     | NOK | https://autobuild.buildroot.org/results/f47e1da68553d335365b187a52aab675e40f714d |     
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/b1e09583fb19e07c8781b2ffe752ba9f58ad0846 | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/c5e758f65ab751fc72af31e561b1e37b9888e9a9 | ORPH
  aarch64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/81690fbd00ad12f987ae4df3d2663a9cfac112a8 | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/24d70795b4fa92c8ed12d1cdb86032eb54a4e9ea | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/1b8b37362f7c44edf569b48cebcc0944b5fd0d5b | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/e49506e9b474d15c859f90a69108c411ba1a69d1 | ORPH
microblazeel |     host-sigsum-go-v1.0.0      | NOK | https://autobuild.buildroot.org/results/d3fa70e61d7d5ffa16e415a0b37aa547472481f2 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/023ab737f27756460315bf1ab4ef3c7422e06b5e |     
    i686     |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/1edd7eb73468238d1b9f028df35bf8e87448310f | ORPH
    i686     |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/0a18d942e9d45b7d68f4895340ff4738dc408fae | ORPH
loongarch64  |         hostapd-2.12.2         | NOK | https://autobuild.buildroot.org/results/73dc963c1518b61af74dcc12ec7cd17c64612544 |     
  aarch64    | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/66ac8b4e1b0e9f214737b4ebc33dacc9f76a0fcb |     
   x86_64    | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/cc91fff1390100dc60af7a4164081c70516ad81e |     
    arm      | kismet-52bcb902e36b2df1562c... | NOK | https://autobuild.buildroot.org/results/7a7c071c145601833934f8031119a553fdf43c52 | ORPH
   sh4aeb    | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/77c49b036a80d4462568044822d66186ce640a82 | ORPH
  mips64el   | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/c2c76d6ade0ca59ca88f502d41052d52a04b05b5 | ORPH
  sparc64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/01abd430e1ac00e5d3cd36de5db50febaac0d38d |     
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/f1ad3f322dc7de3fcb754523e4873e74da44130d | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/5c6b18f5aa52ea4b73848e67360e1d421ab887cd | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/53db8681018290a3e02a5b4e6486ef0c367f0b65 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/9b4167399d3fecc02c453d7f47636d3530f4651c | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/9f0a0bec57c605336ffdef0119d6c001c22ad302 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/58ed8dc47c705d29041fc2be03e715d3bb84867a | ORPH
  riscv64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/76ccc0070418205985a105ef4909c21a1ae15791 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/635c08ab781ac07595fa0b3b88a671f355d984e0 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/3fc455ecdb89cf2d9aa3d87e0d5dd997ed9dfe8e | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/68b7abd2dc7826e72931d17ea2e449bb17da0f33 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/d022de0e6c7ebbcc450e4b6654fef69106f9f26e | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/d5b5ddfe4a00447efd6cb86a9a904a152f78e11a | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/fc6e4911920be8466046dd01813ed15e14c95691 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/acfc663baed7be44621a87d1d4578c425963b2bc | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/2b45f44169a8663820108c4919f32657963d692f | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/932f9e1fd9913b981f0a644bcd52418a470ac043 | ORPH
  mips64el   |           libopenssl           | TIM | https://autobuild.buildroot.org/results/c0ccf4c2e46c720658dd50ad943e9bf195386a51 |     
powerpc64le  |       libopenssl-3.5.10        | NOK | https://autobuild.buildroot.org/results/df2b795322e1d555f8300763e80670b32c6c567e |     
    arm      |         libressl-4.4.1         | NOK | https://autobuild.buildroot.org/results/9017615c4e9a3b12a2b1bac89af57ff24e05da81 | ORPH
powerpc64le  |         libressl-4.4.1         | NOK | https://autobuild.buildroot.org/results/704ebda483dfb8f0a2f0a7335e685ba7704b85a6 | ORPH
    arm      |         libressl-4.4.1         | NOK | https://autobuild.buildroot.org/results/150d07fe441ffe9f2f998dc6f751da6a04810611 | ORPH
powerpc64le  |         libupnpp-1.0.3         | NOK | https://autobuild.buildroot.org/results/224091105e19d259d979245d2de397effc02c322 | ORPH
    arm      |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/f31eb47ac05619e784d9a7109d55881ca3f6af4e |     
   x86_64    |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/f6e29ee1afd8449f6954080ad7d7087d7fbbb717 |     
powerpc64le  |         linux-5.10.276         | NOK | https://autobuild.buildroot.org/results/618d29bc3dad82a9abe40396fcd83b69c5a3fa0b | ORPH
powerpc64le  |          linux-7.3.11          | NOK | https://autobuild.buildroot.org/results/09982d7bf47c74dd0cf6d9a8a9ac61c697ec99fb | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/2ed1e7c23b5fbc6997422000ff8bbf67fc5cdb06 | ORPH
    i686     |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/16ee47cbcb5a8228cd578a3bfaa0d50dcf2702bb | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/ac63749353b989dd07631fadf519150fd2cdc9bc | ORPH
    arm      |          llvm-23.1.8           | NOK | https://autobuild.buildroot.org/results/10181421535fcbeb81f7d8635ae3ed843f10188c |     
    i686     |     ltp-testsuite-20260930     | NOK | https://autobuild.buildroot.org/results/17a4ab53599b48712504f1a09540e7fcbf703059 |     
  aarch64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/594ed4088f5b3b46f8872e4b73f6edc981921047 |     
    arm      |           lxc-6.0.6            | NOK | https://autobuild.buildroot.org/results/77d085a9afaba3051535597cc292b0f986765823 |     
  mips64el   |      ncurses-6.6-20251231      | NOK | https://autobuild.buildroot.org/results/164d795bd5d22077da546bd30d3c4692e00c4ae2 | ORPH
    i686     |       nodejs-src-22.23.5       | NOK | https://autobuild.buildroot.org/results/8b13c6389398e6a840c9548295c8ccd8e88e9724 |     
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/b6b0bdb84f84ce0aaee0d79bf419a2d79107ebec | ORPH
  mips64el   |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/7005ee54251b7fb7fe751025e7284a3da37e05cd | ORPH
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/1a1eb964e3a8c084a2b7a31c8440a4764199f1bb |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/42ddcf308faf3b39032f5bae58019128f079a38c |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/36c97ff20a477d99cf05460f5e08326faf595ac9 |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/839ce5a82f7f03bce82711f991e0d75a408fbfe6 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/4146024c15b6afa038b24650c9730c127149d2dd |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/ec8cfd11609653032bff9babb220851c3e4f0782 |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/d471ce8b5a5d8d451e10c31bca58f3fbc1d36826 |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/e4bf182cd2f43a5bc5ae3016b4be686c07ace5f7 |     
    m68k     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/671dd9aa5ef04f7b0ec8820cf130ece38165c02e |     
   x86_64    |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/2eb833b20cfa63d8869b9846013314715d187c18 |     
powerpc64le  |           php-8.6.1            | NOK | https://autobuild.buildroot.org/results/33b2ac1a5293139c5a97388366db96cd3b52eaf4 |     
powerpc64le  |           php-8.6.1            | NOK | https://autobuild.buildroot.org/results/83782fa358e58f7f32ad9888d6cf35a2a300d039 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/a48d5f7193fbb78ebf8092d398cdb3c7359c3c19 |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/b41226327af3a15ae1025af2d26e877d8a7b76e9 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/f57a75722cd6673fbfd561558a8ab1ef9b898a08 |     
  sparc64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/d8e3e6ca79d81080e77ac47c723907458ebb2f2b |     
    arm      |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/b17550339aaebc7a335328bc34a0e9d8f1e0bdc5 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/7d8aa58a1186681247be91a58d3620b81bcd5158 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/bc93b00d7912b85fd52f47670df50258094ba71e |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/385d5c923dd6b436f9560f1d664109e845e2afd1 |     
    i686     |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/d3fc33dc7bce6e6695f9747dbefef287972484ec |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/556a37dd6e233d3d3e3c1a82d00775ee36a49036 |     
   x86_64    |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/a746fb1223f6c82ec04203a2af8e46fb6e809a96 |     
powerpc64le  |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/06157da212cb63092d547c065da6611e6700ff17 |     
    or1k     |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/bcc65f942af84ba40e06d21562c2bd3c5acb599f |     
  mips64el   |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/6fad86d232208e6b6ada4223840834fcbef50e1d |     
  aarch64    |     python-mwclient-0.11.0     | NOK | https://autobuild.buildroot.org/results/be7eec727152454e051133f35f6b059be637db58 |     
  mips64el   |     python-mwclient-0.11.0     | NOK | https://autobuild.buildroot.org/results/e8a5d93810a14ad93b15ff85cffbbd0ff93fc47d |     
  mips64el   |     python-mwclient-0.11.0     | NOK | https://autobuild.buildroot.org/results/89bfe87b6be9c4037187ef9e3e61ed580e0295d7 |     
    i686     |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/e8be194a66695730f581e5a7e65a13bc55b378d9 |     
    arm      |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/ef81d822d28126fb3e65fa0287a216830a09988c |     
    arm      |     python-reedsolo-2.0.13     | NOK | https://autobuild.buildroot.org/results/57bba0f37a93546a5ae972b657e930d5a1f37722 |     
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/456fb1abfccceefaa81df985fef52f3f1932db33 |     
 aarch64_be  |         python3-3.15.3         | NOK | https://autobuild.buildroot.org/results/df359cd566f21ed8409a612a20b590f1724b5dba |     
    arm      |         python3-3.15.3         | NOK | https://autobuild.buildroot.org/results/4b68df792f11cb03e94caa59f9a3c5276eb047a3 |     
powerpc64le  | rtl8189fs-13bbdbc750bfaa37f... | NOK | https://autobuild.buildroot.org/results/01488cf8f11cbb3b8ddb6774477fec1dee8b469c |     
powerpc64le  | rtl8189fs-13bbdbc750bfaa37f... | NOK | https://autobuild.buildroot.org/results/8d3359362f1d977198030904d66c565548109203 |     
  mips64el   |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/70b1a558888a53a1b87d2daa5336a12afd2ce3d9 |     
    i686     |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/8fd508225df8b65d2eef9044ea06442ab670d5bf | ORPH
  mips64el   |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/4c3a302527ecf2b114d4d7acff03994ac118befd | ORPH
    i686     |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/922600356abfdf4ec6c3c812a38408cbd4834888 | ORPH
  riscv64    |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/c13d7cdb1df6ff5ca8bae22bac905466d3c3a3c0 | ORPH
  aarch64    |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/3fd7b76c0dcd5ccf49a643ea3eb88c3c6e091949 | ORPH
    i686     |          seatd-0.9.3           | NOK | https://autobuild.buildroot.org/results/bb2626c7b8044683ebb54dfd9e7bf069efe1a09b | ORPH
    arm      |          seatd-0.9.3           | NOK | https://autobuild.buildroot.org/results/5c651a0d241797c81e1b60580d44ed2b3d46ee24 | ORPH
    or1k     |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/04e3bb95c698d4444500b255c9214d67acae473e |     
    arm      |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/6285ca1ee4e01b812fd2fd335802779712525cdf |     
    i686     |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/5cb824ca1d2a868c0b245d2188e2395d559c7aa2 |     
   x86_64    |       tailscale-1.106.4        | NOK | https://autobuild.buildroot.org/results/223bd4ea18919a12eb5d7e7876503ce87fff061e |     
    i686     |     tensorflow-lite-2.11.0     | NOK | https://autobuild.buildroot.org/results/556aaaeefcccbde83d828e722e92683266ed6b4c |     
    i686     |       tpm2-pkcs11-1.10.1       | NOK | https://autobuild.buildroot.org/results/f3339d3dbb0015d62bde2ee43819374a7ecac071 |     
   x86_64    |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/88955b6b679059e5930ae3782f639048898fb70a | ORPH
  powerpc    |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/ef6a3d94f67f612789604184f922a98a914203ba | ORPH
    arc      |         uclibc-1.0.61          | NOK | https://autobuild.buildroot.org/results/4dae931e8631e5da4fe5a39ae574139f3107df24 |     
    arc      |         uclibc-1.0.61          | NOK | https://autobuild.buildroot.org/results/113c2ca9460dad720d030173e3aea389f86ca3ef |     
    arc      |         uclibc-1.0.61          | NOK | https://autobuild.buildroot.org/results/6b3654ca8e4e16bca9b3375ef3bb3f13e7df47a0 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/94bae047cf29fa03154201a996f62f718fb4e967 |     
   sparc     |            unknown             | NOK | https://autobuild.buildroot.org/results/acd4d3aa445779b563eef6b2eec0c2f63e8db61f |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/eb07524d58b0f885961c49a4d0d9e077b20d3470 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c55538f5f9e6ecf89d84e49c063b530c222f93c8 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/291049b7a34f5f3f3e8d00d2f5a1b2e220ff30eb |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/9612661f854ea911a80f0d8196d1fdccaaabf01e |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c6a036202ba4ebae3f469543eacf1af82b911bca |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/b33bf943348a4f07f851133351434ea958642407 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/1a6dea4b6399c017bc1848e26bbe57cb4f285554 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/b60ddc99161913d84a392525f677de6c4a3c98da |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/d51ba31384af1df0a3e926d7c45cd2d724155710 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/da26363d433dcdf346a1b17d04e3e4fb9be7d015 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/86568af11b67185ba8e02d7e9803aea982df68f7 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/3d061cf44eee4aa41234019b34767b725da8b436 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/cf82514699cfcf24d1e3a4c02cacfc65daf9da03 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/0ed463149db2c6a9a8ab8b0d4d8c4c875323b00c |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/66e1a508d69287f163f93474678bef5f538e10f8 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/a5e762f75af97d3fc845eb9b71b56613ba5959fc |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/a73f9b118ee03acc40da5b3336c075b2d7650f5a |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/44f54e6e71a553ebd5a094fb4ddfddf56c19784b |     
  powerpc    |            unknown             | NOK | https://autobuild.buildroot.org/results/ba1b06a523af793877b3d2673f3ca2f5f4db7c94 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/6683075a40597044d2719a6d9cd0c740b52b9dd7 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/ba353632d7fba498f26ee09d5ce1b987d2ce3589 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/f39869995a94390b5e37df768f1785cf15e563d2 |     
    i686     | x264-0480cb05fa188d37ae87e8... | NOK | https://autobuild.buildroot.org/results/d0f953d15f92796897855fc528ab6eb8e69c4153 |     
    i686     | x264-0480cb05fa188d37ae87e8... | NOK | https://autobuild.buildroot.org/results/397500a267c4a43cc3fc12097bc4a5f41ca60b5f |     
    i686     |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/4a7fbc1e378a1b0056512d5f38f0cd0cdb3f77fb |     
  mips64el   |      xtables-addons-3.24       | NOK | https://autobuild.buildroot.org/results/6602127e80e2c0e7d58cca7691fc09dedf78c98d | ORPH
    i686     |      xtables-addons-3.24       | NOK | https://autobuild.buildroot.org/results/5ecd97b0447fdebdc4e305298190367c33300e00 | ORPH
  mips64el   |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/4ef2c3e3ef92d380d30fd7a4a8107ca4b3ab42a5 | ORPH
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/b6db02ca0f761414a701a7b43f5ec6a326a4dc70 | ORPH
    arm      |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/c60cb0845043153555faa8b2b609415d5ddb45ac | ORPH
    arm      |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/fa4bc311491890ee56fdba45ebafb6b8890598d4 | ORPH
   x86_64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/ccf9ab555b2f4dc5a5c0be8c0fbb2186221efe3e | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                       unknown | 2 
                     acl-2.4.0 | 1 
               libglib2-2.90.2 | 1 
   openvmtools-13.1.0-25218885 | 1 
        python-pymupdf-1.23.22 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/0b5ba91e05f71ff51fd2e0a842643582e03ddcfb |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/6bc2cfae83a83f70efa2c7d2a9ac4e2500b745c3 |     
  aarch64    |  openvmtools-13.1.0-25218885   | NOK | https://autobuild.buildroot.org/results/4af61fddb8a61c539ee6663c36ce1d5e22941130 |     
    arm      |     python-pymupdf-1.23.22     | NOK | https://autobuild.buildroot.org/results/8159b63cb2de28581534c6b4d8d892f83622e089 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/02bd182f507aa1921f9b7c29d88e6bcd40b72f83 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/8b7c58dc1767726177d10271b590ae409e081235 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                  guile-3.0.11 | 1 
                  libva-2.24.1 | 1 
                     yq-4.49.2 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |          guile-3.0.11          | NOK | https://autobuild.buildroot.org/results/680137a542118e72240ad840c8242ff703bfb2d0 |     
  mips64el   |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/e16f66c858516ef02b70b5e0b290a6fb4832c3ab |     
    i686     |           yq-4.49.2            | NOK | https://autobuild.buildroot.org/results/682b98b22a912e72e9e658460c84f9cbd5c7d9cd |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

              dropbear-2026.95 | 2 
        host-python-lxml-5.3.0 | 2 
                bpftool-v7.1.0 | 1 
          cloudflared-2025.1.0 | 1 
            gdk-pixbuf-2.42.12 | 1 
                haproxy-2.6.32 | 1 
              host-rust-1.82.0 | 1 
            host-skopeo-1.18.0 | 1 
     libphidget-2.1.9.20190409 | 1 
                 logsurfer-1.8 | 1 
        ltp-testsuite-20250130 | 1 
             parsec-tool-0.7.0 | 1 
       python-netifaces-0.11.0 | 1 
                       unknown | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |         bpftool-v7.1.0         | NOK | https://autobuild.buildroot.org/results/a4ec57b031a4cdea0745b5914307bedf117ae5d2 |     
   x86_64    |      cloudflared-2025.1.0      | NOK | https://autobuild.buildroot.org/results/97d0b922c002112d9a0909d5584f20d5a93e2ac2 |     
    arm      |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/1f6ff8c7eadd682942220b72bd6493bbcfb08093 |     
powerpc64le  |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/78795d44794a764af33b2c110b4c211fb5142eb7 |     
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/8d63c0c589b6d5282972e5c7fbf61c3c18fdf8b7 | ORPH
    i686     |         haproxy-2.6.32         | NOK | https://autobuild.buildroot.org/results/c3d276faeef670d95d2637008837f2bb2edef358 |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/5d88e57e9b6bb0c70d458c4daabb47c2e8dd280d |     
    i686     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/e4783fc81c1ad91df85dbb50d7531cfed499cabf |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/9b27bc31a73a9d022744bed615d524d4e5addc61 |     
  riscv64    |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/6ab893b43b02fa4d917481e9a027b07bc7da6cd2 |     
   x86_64    |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/24ae9207556ebbcba65e04a3c31fb98324306c8b |     
   x86_64    |         logsurfer-1.8          | NOK | https://autobuild.buildroot.org/results/a171f5a3b4b0cbb52a29b8b488cb358e1b778ba0 |     
  mips64el   |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/ee8ea9ef41aafb76f272bbcfda3b7437d4762b0b |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/a9f42be33cda9d39a24c3f021b32ab9862cd73e0 |     
  mips64el   |    python-netifaces-0.11.0     | NOK | https://autobuild.buildroot.org/results/58243678706e3c2d172c90cf3ccfdacfed9af11d |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/2800caf00488138e0ace1cfdc533c09aef697b2f |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
