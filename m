Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF762606A32C
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eTZPhuBE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srSQW0BA
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBFD040753;
	Tue,  1 Dec 2026 04:27:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FvLCnFYLVAEQ; Tue,  1 Dec 2026 04:27:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 991BB4074F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796099231;
	b=IqMC03iSkGmduYbnKmiaSG5dvxl0knt2F7ZD/rIfHd/Hf47+Xt7qW08hBGG2LgUcIiEH
	 iZgEemi+Nd0v/DN57rsdB7BIzoU6I+xvA9zYN1EkN3h6zFFiTbumFY9ZmrFQMwQhSL+Fw
	 gYHNkbcSNR5O3YvrsCQU9I2fNZnWU9boiF7GJul/g7hO+lDWmC1bf07Xns7NhRIhXzG1s
	 nLyEZMzDmarAroWz2bHaLtL5dLIrQdu1mPzjfy4YyB3hlGmpvndsTBct0ykYfY0TDGQbu
	 4YogFFfljnZa1k4qEVVS0/ZIhQ8s4i4uc4oxwd3dQkRS4VNRfTtaQ+LEeWjDaG7fiWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796099231;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=85dy48N0ia+DLZpAIvc5PAdiP72EhmtZa0kO2mEa+YY=;
	b=mTGBc1/W5JLs30RpstiY1+4GBlUHqCOTVrmnssG+jyQjRlyXd45pnd+sGBbqUg1X7J6t
	 r7JsiOPrEjbPHIFmR83L3YJu+I3d2RJ0kAbbs85OY/lfAJ9rwEn+wZJjZMBoqVnImAo6Q
	 W0A0dSA5EyPBPjt83OqfFfRqtcIfucoZdBv7kv5chWUKOzxRacVtTBhn1IYjKvR8gV2iV
	 UK7MLMVcPP2j1aPaPDW9mr2Q5dypK0NmcMXbe7fI9LDSIHhAzhLNrwF9J4RU+ndzK2rJJ
	 CQ0IsI3FHfF5HQFrdNXvvNYZveAkh9BdXjjRm5C+kG+iTPogY2retE72nHmZ7dyhtnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796099231;
	bh=85dy48N0ia+DLZpAIvc5PAdiP72EhmtZa0kO2mEa+YY=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=eTZPhuBEzmOybOk8uUgfrKxl/BNBGK+z8L4QcYRy1zQO5iAaW5L8g7FPzbmonDtc8
	 E0jMFF8JlpaCWofgJuHP6yywdQ7Ej4YSlUeSlkUEwCMW/CEihcgANLARM3BGW9Nj+1
	 TpuRtaLw9CPICRvRxBOuKF6zaSTCMDbmNnIOBMXCGXF2paMflc7rszJDuBuh0wK7WF
	 3NuN2UnJtYE+KFMrV7P7motQgz9Z5WY0CjNGKb7J8jiu0tToCHVZ6zVhuiz/t1UkF0
	 UcniiUR1Jqaqv6Dsevjwv/bQGtEog9XC6XMwu18AEiMvHKRhQUHE3xZ/OgO0BSeqZC
	 gcFrv44ev/cxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 991BB4074F;
	Tue,  1 Dec 2026 04:27:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DC2BAA0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 04:27:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CAE8A401FE
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 04:27:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YacparsXTmMV for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 04:27:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6FCF640024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=srSQW0BA
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6FCF640024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 04:27:09 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so115746935e9.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 20:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796099227; x=1796704027; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rTiha5l+fn+sO3OfnyW2GbBLc7YQWSn7LJ6MvBYL0YM=;
 b=srSQW0BAzqQlYLtdSs9RZmg0uzwbhLY32rdhbRc7fFPZ3M8haixf11RVuhXXD4VLAN
 WG5Umno9LHC5cS+Pc2Crk8g2B4nOczO3G8H3EBS553HJmdjRMMyyTUqUMaSv0CVSU+ET
 BjOZECjKdGvTlVjkc+aFYnpovdvfOh4zlK7NEztcKaZW79CsDizhnc7xriuisdL/QXhU
 /T0cSI5As2OZdT9suhehLveTEVEJCqRs84cZLOT1h11//9wZufgUEYaq7nwPvV4w1wOa
 MZTRsHKdbl1lpXg7DhwpETeAujcyR824FTZ4A6MYiDdWPAySOL7YZyUAKnNB7Veto7QZ
 TV9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796099227; x=1796704027;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rTiha5l+fn+sO3OfnyW2GbBLc7YQWSn7LJ6MvBYL0YM=;
 b=PbkANfd3E4/IvdQI9p9bY72ytVxLZGqGwvqkltHhUoHSYNgu5yOklcwviLcjLav0Zi
 +TmwCg7ry21r1b5qQOcmGIVazBeDUCp6t6n5L4jZaY/dsFNBTbEpLWu8W7oVeVEOdYjy
 T5CSP7B6LcayqpFOJdWl1lk3JuI69K0i9dsJBFlsuPzFWItrn9ub3aRTucSb3+ZfK3ip
 1L+PO55mjNI6AuKuVAlb1LgK24pViZuud3EKVFif6fxT4NfSsQMlnNDlS6rHEhIJhLd8
 4mAOVtjINck3WnFL2JzMx+PICh/Y19K771KIp69Oh6eaV/1OQzSmcYbSd1Pmc5gcJmkW
 sKDA==
X-Gm-Message-State: APuU4Z/W0kxSJ98EWAUr20oexopMsuh65RZ9HSmX0qK60e3bpsBRxJ2I
 2gsSf8nGv7dnMWbx621C94nCqJQTzRChdWIlXpw7JFh37HNrGiwVuK25n94wXAkz
X-Gm-Gg: AZFdTZf7NqZ1cOlNNtpXMbs6bu+HbfvI++vmdydmJQbNPsswQnCA8Ohtsrt7GLxb3xG
 F+/yMFlzJCL89jk8pYZTsd6AUsalpKfbRV51LBwXYRkfnRJecnpx+cJCdbkbmvrF322Uuc4tv2P
 yzO9HkCIo/bu0qFdBy/5FHXN8i18Vg8RZinUv5r1nEEQCar/eaKlAjrWHacejzr6U1FqlAmrySG
 lDjPyFDoBtjrP3bJxfYccJzIPyh9o+Tu7Qfeog4k3OWnQwESqIG0fO+tyxIRKesZT686DBaogNG
 q9ngb3RH0YSMHrrFtcItUN+hX1U9qSW+o//yTWr7xR2Vm1zqDBMzp2T/hlcdyaYv77VciiQynhC
 XE0BIeir/QKH13nAwQ1TklbH6oRvg6SbjPx1zfE7arIc2NgjZTo3vDrNM2qZqvlC5sCeNzHfz6Z
 omsAb+hWoF+WP1z/eI7urOuvhZFdzTCMfY/INV3nwpyTCXXbu4CMQn24/oZL0xyeyItpV+D5qTr
 VsdFmNMd6Bw9sSc0zaAfGHCiJtTG3a4l+TtwvmzI3qRnY0y1/u3gHIbzKRZwe5VCQQDpSyN+hRl
 9Q3BxSaCw08XsiPnhWXsW5hwkDCiSkFy
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id
 5b1f17b1804b1-4bbc483eda4mr108916515e9.1.1796099227016; 
 Mon, 30 Nov 2026 20:27:07 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b3a7sm1091890685e9.3.2026.11.30.20.27.06
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 20:27:06 -0800 (PST)
Message-ID: <6b0e4c9a.ffcceceb.3940d1.a677@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Tue, 01 Dec 2026 04:27:06 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-11-30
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

Autobuild statistics for 2026-11-30
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  5  |  3  |  0  |  8  |
  2026.08.x  |  2  |  1  |  0  |  3  |
    master   | 29  | 39  |  0  | 68  |
     next    |  0  |  3  |  0  |  3  |

Classification of failures by reason for master
-----------------------------------------------

             host-libbpf-1.6.2 | 5 
    host-mender-artifact-4.4.2 | 3 
                   perl-5.42.3 | 2 
raw2rgbpnm-f28b903ca63b4c22... | 2 
                   s6-2.13.1.0 | 2 
azmq-v1.0.3-54-g819b24035cf... | 1 
                  chawan-0.5.1 | 1 
             dahdi-linux-3.3.0 | 1 
        edk2-edk2-stable202608 | 1 
firmware-utils-c42a3bc53da8... | 1 
             fswebcam-20200725 | 1 
             glibmm2_66-2.66.8 | 1 
       host-gcc-initial-15.3.0 | 1 
              host-rust-1.99.1 | 1 
                host-wine-11.0 | 1 
          host-xfsprogs-6.19.0 | 1 
            libargon2-20190702 | 1 
libesmtp-v1.1.0-14-g335ee8d... | 1 
               madplay-0.15.2b | 1 
                 mbedtls-3.6.7 | 1 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 1 
             open62541-v1.5.10 | 1 
 qcom-db410c-firmware-1034.2.1 | 1 
                   rsync-3.5.2 | 1 
             superiotool-24.05 | 1 
                       unknown | 1 
        ux500-firmware-1.1.3-6 | 1 
               valgrind-3.27.1 | 1 
                  xvisor-0.3.2 | 1 
                  xxhash-0.8.4 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   | azmq-v1.0.3-54-g819b24035cf... | NOK | https://autobuild.buildroot.org/results/976c3f01b83ca9167e2a67d2bb6f073ca0ccfaa8 |     
   x86_64    |          chawan-0.5.1          | NOK | https://autobuild.buildroot.org/results/adccff673bed430b083c30730622fbe815a3d8ff |     
    i686     |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/40a2741c79a9d91a56ce94dda584ec0afaec1626 | ORPH
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/b745d02b197fff25e123baf58b490b8360debfb1 |     
  aarch64    | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/9f4eccd47112f6a2ed6071d4f39773a9d49b4814 |     
    i686     |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/88e3f823ad71865dcfc9dd8d22f8f09d05b7ba06 |     
    i686     |       glibmm2_66-2.66.8        | NOK | https://autobuild.buildroot.org/results/240dcbf3b6d4f14f76ef96680f272b4fdca75d86 |     
    arm      |    host-gcc-initial-15.3.0     | NOK | https://autobuild.buildroot.org/results/639f66fe6b89881fa61dae5b646b2307d6f10fde |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/de8382ccbd27f6e8b8515d13c9e16414ce825197 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/8f9ae8ab2fc45e142f7393871a51ee56f9862deb |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/d08e44eb7fb5ff1764b70f6912ff25701e652042 |     
  powerpc    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/5d4da4fdf3f2c379775640f421c147045cb39d14 |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/1aaf489d601aacf36a5428a9a1d28bafe0ca52b2 |     
   x86_64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/56918a3bef66a02190d041cb459903d39e0fa12e |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/fedd3cada792f2c79284da4ab3280baab64c35ad |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/2b8a47f2330838a7c40f82ce8736f1fec5f86a9d |     
   x86_64    |        host-rust-1.99.1        | NOK | https://autobuild.buildroot.org/results/822986d2b86d9f584c4a4a2c3130163e007355de |     
    i686     |         host-wine-11.0         | NOK | https://autobuild.buildroot.org/results/2f55cc97d3eb274d277f41ae16a3c4ccae612a31 |     
   x86_64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/44494c88e32fb8926b8dd600f4a035e65da7f7df | ORPH
loongarch64  |       libargon2-20190702       | NOK | https://autobuild.buildroot.org/results/6c8ac5f36eacfa402edcb7ba3daa9e60edf046d5 |     
powerpc64le  | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/cc1e0ea19333f7f72090cc53d09d398baffcb9f8 | ORPH
powerpc64le  |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/7931a177ba780169d60c519d8028efefe6b7bc90 | ORPH
    arm      |         mbedtls-3.6.7          | NOK | https://autobuild.buildroot.org/results/e7aee41107033dbed1ca19c0d1d1f0e7a6b1c743 |     
  riscv64    |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/59ee9679cbc45b2f97c0310b1f5337932bff4a99 |     
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/5791475599f4c32bfa5656f657872d2df1ae00cf | ORPH
  mips64el   |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/a5fcb9b73c2faaaaa54bfce7740a63f6f72133aa |     
    arm      |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/e2beab24206ca8caae05a885a0e4a0b9880fc753 |     
  aarch64    | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/547814e9db76b4b1f1ccd935750d7f895a427f7b |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/97fcdd0b6541371860217f901d8c048d6957ab58 |     
    i686     | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/caa8865e8e8c3b740213238b81fe460fa488ac3c |     
  aarch64    |          rsync-3.5.2           | NOK | https://autobuild.buildroot.org/results/2d0fe8df162fc6883662b0d311f4aec77302aafc |     
   x86_64    |          s6-2.13.1.0           | NOK | https://autobuild.buildroot.org/results/b31dc6e2a8d4e0c4011afa73ec690d046d0baf80 |     
  mips64el   |          s6-2.13.1.0           | NOK | https://autobuild.buildroot.org/results/7027ccfba1962023e51445b9f0e27d902d6fe9c1 |     
   x86_64    |       superiotool-24.05        | NOK | https://autobuild.buildroot.org/results/7b59e6308e35413be530220ad6a4fba5b9e2dbab |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/a8220cfbf110d2508c757c96b73d895f89c6efc6 |     
  aarch64    |     ux500-firmware-1.1.3-6     | NOK | https://autobuild.buildroot.org/results/8d486b9406eb7ed6aa15c48fc8aac8e2d437e77b | ORPH
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/5011f55c79996d5a5c5f697d594e842bbcfd3c47 | ORPH
  aarch64    |          xvisor-0.3.2          | NOK | https://autobuild.buildroot.org/results/8c5dd6d093d57b44bfde27dc5a57988dade50f6a |     
powerpc64le  |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/acb4cc36903221f6b0f3aa23fd40ca270c2ec8a0 | ORPH


Classification of failures by reason for next
---------------------------------------------

                drogon-v1.9.14 | 1 
                 glibmm-2.76.0 | 1 
                 zellij-0.46.0 | 1 


Detail of failures for next
---------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |         drogon-v1.9.14         | NOK | https://autobuild.buildroot.org/results/ddca2649914bec40b811d76b36951848e24e43e3 |     
  mips64el   |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/b8e521aa79d96bacbf6c6fe76cdf8b133f5f1a74 |     
  aarch64    |         zellij-0.46.0          | NOK | https://autobuild.buildroot.org/results/888f297366e2bc1c9dd2f4f2106923adfa2fbf7d |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                 openmpi-4.1.8 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    m68k     |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/db7f27d23bf631fce22fb4b50a99a26a8f4967f8 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

            dt-utils-2023.11.0 | 1 
                 logsurfer-1.8 | 1 
  wireguard-tools-1.0.20210914 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  aarch64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/20109c7162351f5d8d94427a8ee2611d3d970a13 |     
   x86_64    |         logsurfer-1.8          | NOK | https://autobuild.buildroot.org/results/a0593c6c192d69256e3c51b90c2b5e6bf403e302 |     
powerpc64le  |  wireguard-tools-1.0.20210914  | NOK | https://autobuild.buildroot.org/results/c62856c3ca3e42e0a02481403c18b44d6a81710a |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
