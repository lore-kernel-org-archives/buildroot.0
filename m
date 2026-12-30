Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39296606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 04:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RkNRFaii;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRWqpCFX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CDB1E404F5;
	Wed, 30 Dec 2026 04:24:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I8tUgPcsHhGi; Wed, 30 Dec 2026 04:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 45F69403AA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798604657;
	b=AQdIL5VTI6vEyeYJ5Ex/GrXtzH9LCJClN1BcFV1TXjnNrk8zbCDho9UtUeGRALUioTl8
	 X1V1mJ1wT7Bs40D/Tzo0vmxVdDXAb9CULI12nFCXIBd6Pc0OHan/yX46jxNnBqloMM94o
	 BjCgRy83QmS3Itvf3TEVJwPZiI3Mem+XtNPHsr4y7cG9MQBHrXJ3/iIylG7kzYKkVUGbt
	 o25pz9c7Z2taIVib5n06e9+kpx4eoudSAJRCxUkmyi8WKOaRLhLgEvPZwypdsTGtI5SdB
	 oQhpGiwUysGtzFA/t+R3LLPssnmGKlXGcLE/A5fybAAy2ETOkhk9PfJBfaW7qJOvOAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798604657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WYfkBbrx5sN1NXbWU1GW1d1SmhipAHpRmXYb9VY5nNI=;
	b=tMS+Qv4mHhpux6nayS1YQd9Lr6sUM9c34ylX7ZaGDb4yqFGty7jEK1YjWy4arwtrKIa8
	 sshst79ouF/vt4h7vdjrpJ1h77f/c+saBvFIo0NQZWjyhlDFjfntqd8vpRgG00mzzTZoM
	 N7G9nv2+yWk0GHoexpDalOvWQ+31/YnlohysmqkY1htfIneUNbffKX+9H2SUDXMPk3W4m
	 TnAXa4TCLQU9ohRewnaJmFW04gKrbhVP2FF9fQ918+RL/UdFzUMfdwEuZ4+UI27Z3QU6R
	 BnZeZ5xvFYRXjpoA4cSTHY4UFzTTmeErsYvKO78SfDCpS+PHIpxgC8xgagMm3UaF3ow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRWqpCFX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798604657;
	bh=WYfkBbrx5sN1NXbWU1GW1d1SmhipAHpRmXYb9VY5nNI=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RkNRFaiiu5wfgwSNUOTRhv6B49NI2gChpjPFCgAewah4eM0hh2eRzEOYt1twyg7m1
	 3bn8z2TK8RymokFL+unJxpTAD97MJxDYhsklUHnHMKaH00w/7mzOYtme9wVthCLhRE
	 LTLC3MgXx0uS6nRdMg3ql6uncaHK8y5Rb53WgR0RN3d2W9e1mh5A2YUivvkogAMGcc
	 y4l8OPVh5Dn90LV/lBBIE5A2CVh5oCZwL0iSFZ0Jqbst9zE5zCEZojpq0WkFu+MLo6
	 J6cu+nzGQ57BKqmqeAhlZnn7xfNpW3l6/KDYEeVbMYwimGEwFm/fXHWmZTmYvgku6F
	 go79uT8zbJgdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45F69403AA;
	Wed, 30 Dec 2026 04:24:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BBBE1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:24:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2D66C403AA
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LMDTx-C6c9ie for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 04:24:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 220FA40305
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=aRWqpCFX
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 220FA40305
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:24:11 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso56105145e9.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 20:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798604649; x=1799209449; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2EFaunIcUJwpAq6ELb0JE/mXRCTAOSMCWe6pW93P8zA=;
 b=aRWqpCFXm4+kgAaObQGom9jnxe8V3h+tLM2R+lEj1uTfRT8LiCv/w3VC/Ug3EZezto
 +CwiTVNW+K4a/Wl2es/G5zY3fbqevNbONbRNPNvdpKq6c5T4mzHUrJdgIGJhT5tL6Hfu
 acGPCZcq36oAQ+HiP6fOrfHPIjWGHC+R5TahU3wQPblGzW+Q9ScuMEfvWZBV3e89bAR5
 Kw+w4m/TrcKQV2Hoi4e7hBJV+792otMdw+shoypl785S64ac0uMEzDzf8C8y2KsgcqFC
 UMqGT67I1uRa6D8V8sbulcWRVXNr66PYeiPsj3iIGLglvZKuwqkcyRSZUrSz4vJN8E3m
 UGFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798604649; x=1799209449;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2EFaunIcUJwpAq6ELb0JE/mXRCTAOSMCWe6pW93P8zA=;
 b=1HUMAOH3u8+RDRSoKr9QFqJ1EjqXaZEkM7r4oovGcmHa0cQj9PBJdxbNutJJiKmx57
 jjkGqmRklibagGV4Zq3e/Xkzy+54XCw1oqTpe2T2PIVMvGVgcV9BtenNm5WeP/C63T6c
 MLIBik0tYLx8RrR2187gLDdKlswgZoxILpra1hbauQCOeMcKrM5wvSRGqIeDuCw2CMy7
 wNVSNUNvMa/SI0LS5CGBLwgN9P/cS84U0Iksm+8oXzMTHkqh9vrL91mrxp49um1PZ/kM
 LOKrofm69Z3YTE5Tz8Na0qXPy4Kxz9Ga9buuMBM7bukIJzenyJMj1vkOuv8bEJdbAv6A
 MlSQ==
X-Gm-Message-State: AB4q+uHnlk4d5bkvIo/q4ZFFgiBqsQCoF9CJoL9Zi6cLbYYoc+iIWAl1
 MoMWZ9wrF7H5F8TYTuQuedUf4TLky7H3f5wJF+UjrpK1YlWuyqyh8BcQ4P80kpC4
X-Gm-Gg: AZFdTZdTrUZGrs38fq6EgvStekfYynU6jtTSixoCxeW9NC1J0zFQF4PfAFMBIMWfuUH
 DYmX07gSgrdBs62Fq/PWHSWblM1iq0J3L2tjLjOsGKZ6UcKrPawoNMPh4I43bB9jZbfuFOyl3lS
 +lpNLX98xy6Yck6ui4ba2axJgwEkbBMvldUWk9F9ZjkFITvWWY/ZJd1/qcuyWF3Yp0YbmgDPW2s
 c/jB2e8zEs6j57p5NbnjpmOzZA8rU26Utq5Nco2bnlZT/bcyCLPm2ArNCnoljmgsIB6gKaodRYW
 y1VlIXt/NsPKKDvaSCHBdvQy2HaCJ1Z3lEwP9uuRmlYGf61MRInRCkvzQ4rd0fj/bNCv8jSTg4u
 K5IT5LLLyt7uz13c5qjefG+/reALm3zizZl5gU45tnO0/o3W7AQ7uF9W3F6LEJx1hKAHQj5htEE
 w1pWZ88k93oET1RVPpI6ss6Tro86W0VlUUY9K8ZSZZYvFJhOf2Z99dux6GU23UVp4UrrSBSOskc
 MqdqoSKNbWtW+8fTTTc6MQISGCxinYomA2qTjoLDL7OfQtp3Y7DGJYQMu8H/V6KlKTNTwfbYJnZ
 mfLAUvdxtjzG+Tjn2SNuD85K+MtdjcZAhQwk731fxK9vfGx0KorW3WrfEM4I3CLDC3K5v65nNdI
 =
X-Received: by 2002:a05:600c:4e90:b0:4bd:84ee:f6d4 with SMTP id
 5b1f17b1804b1-4bdcf8b5cbemr407088925e9.16.1798604649187; 
 Tue, 29 Dec 2026 20:24:09 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46c0163sm564046765e9.3.2026.12.29.20.24.08
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 20:24:08 -0800 (PST)
Message-ID: <6b348768.7e3d83f3.11777f.4461@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Wed, 30 Dec 2026 04:24:08 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-29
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-29
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  2  | 22  |  0  | 24  |
  2026.08.x  |  5  |  6  |  0  | 11  |
  2026.11.x  |  5  |  5  |  0  | 10  |
    master   | 79  | 219 |  0  | 298 |

Classification of failures by reason for master
-----------------------------------------------

                 libmad-0.16.5 | 31
                       unknown | 16
                host-odb-2.4.0 | 10
           oath-toolkit-2.6.14 | 7 
                     crun-1.24 | 6 
        python-automat-25.4.16 | 6 
                   perl-5.44.0 | 5 
             host-libbpf-1.6.2 | 4 
 ibm-sw-tpm2-rev183-2026-08-26 | 4 
             parsec-tool-0.7.0 | 4 
                     acl-2.4.0 | 3 
                        chawan | 3 
              fastfetch-2.73.1 | 3 
    host-mender-artifact-4.4.2 | 3 
                  libbpf-1.6.2 | 3 
       sp-oops-extract-0.0.7-1 | 3 
                 systemd-262.2 | 3 
                  xxhash-0.8.4 | 3 
             alsa-lib-1.2.16.1 | 2 
                bpftool-v7.5.0 | 2 
             dahdi-linux-3.4.0 | 2 
            dt-utils-2023.11.0 | 2 
        edk2-edk2-stable202608 | 2 
            gdk-pixbuf-2.42.12 | 2 
            host-mfgtools-0.02 | 2 
               libglib2-2.90.2 | 2 
                  libva-2.24.1 | 2 
             libxmlsec1-1.3.13 | 2 
               linux-pam-1.7.4 | 2 
              llama-cpp-b10702 | 2 
                    lua-ev-1.5 | 2 
                      mksh-59c | 2 
             open62541-v1.5.10 | 2 
               pulseaudio-17.0 | 2 
          python-grpclib-0.4.9 | 2 
        python-mimeparse-2.0.0 | 2 
python-remi-2022.7.27-37-g1... | 2 
                 uclibc-1.0.61 | 2 
                 xenomai-3.2.5 | 2 
               aircrack-ng-1.7 | 1 
am33x-cm3-fb484c5e54f2e31cf... | 1 
                     apr-1.7.6 | 1 
                 cdrkit-1.1.11 | 1 
                  chawan-0.5.4 | 1 
              containerd-2.3.7 | 1 
                 dc3dd-7.2.641 | 1 
                    dpdk-26.11 | 1 
                    dust-1.2.3 | 1 
                    ffmpeg-9.1 | 1 
              fluent-bit-5.1.2 | 1 
fs/f2fs/f2fs.mk:64: /home/a... | 1 
fs/oci/oci.mk:105: /home/au... | 1 
               gst1-imx-0.13.1 | 1 
              gst1-shark-0.9.1 | 1 
        host-python-cppy-1.3.1 | 1 
   host-python-patch-ng-1.19.1 | 1 
             host-rust-1.100.1 | 1 
         host-ti-cgt-pru-2.3.3 | 1 
          host-xfsprogs-6.19.0 | 1 
               iptables-1.8.13 | 1 
                   k3conf-v0.4 | 1 
         libcamera-apps-1.14.0 | 1 
libcamera-v0.7.2-167-g8fe1f... | 1 
               libinput-1.31.3 | 1 
                libmbim-1.34.0 | 1 
             libopenssl-3.5.10 | 1 
               libunwind-1.8.3 | 1 
                  linux-7.3.10 | 1 
                  ltrace-0.8.1 | 1 
          matchbox-fakekey-0.3 | 1 
                 mbedtls-3.6.7 | 1 
                 mesa3d-26.3.3 | 1 
                   neon-0.37.1 | 1 
                netbird-0.81.5 | 1 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 1 
                opendoas-6.8.2 | 1 
                   p7zip-17.06 | 1 
      passt-2026_07_28.f8df3f1 | 1 
       python-autobahn-26.11.2 | 1 
        python-executing-2.3.0 | 1 
python-farama-notifications... | 1 
          python-pathpy-12.5.0 | 1 
          python-pycares-5.2.1 | 1 
           python-pynacl-1.6.2 | 1 
      python-pyrsistent-0.20.0 | 1 
        python-reedsolo-2.0.13 | 1 
                python3-3.15.3 | 1 
            resiprocate-1.14.0 | 1 
rtl8821au-3eee07cb78dd0bc9a... | 1 
                 rtl_433-25.12 | 1 
                   s6-2.13.1.0 | 1 
            tpm2-pkcs11-1.10.1 | 1 
                tpm2-tss-4.2.3 | 1 
           uboot-tools-2026.07 | 1 
uclibc-ng-test-9f3ae35faad8... | 1 
             util-linux-2.42.4 | 1 
               valgrind-3.27.1 | 1 
            vorbis-tools-1.4.3 | 1 
                wtfutil-0.47.1 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/6afcfe83505c1194f9fe51dbd672d4353ef4950d |     
  mips64el   |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/e6c4f4b52342ad657849f18d33b0883624088e77 |     
    i686     |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/c967282c912f8aa97b331aedfa444f15abe04c11 |     
  aarch64    |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/65df11c70e8d6552ab1c65d6057a44bbdf19628c |     
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/d90f88f34fe3875604c7bc20062d04a66caf582b |     
    i686     |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/cf74753038b9888c93495d887c30e0453b402f7c |     
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/9bf01fc8c3fe8b9922f82937d13e4170b959a377 | ORPH
   x86_64    |           apr-1.7.6            | NOK | https://autobuild.buildroot.org/results/6ef076cc2122f2a3fce9ae32392e20fa74176d29 |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/5b6ec72712615a24cccf7bea13cf21661f4cf8d1 |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/de62d95c37ed06e3d3a334618f0546ff5ec10ee7 |     
    arc      |         cdrkit-1.1.11          | NOK | https://autobuild.buildroot.org/results/9ed1172c4380544b081a7d601224fb46d875ddc4 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/e98e2b32acdb30b8ec5e31e813b4eee27fb1eff5 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/0bd040ef4bcb2f20d29dc041ea13fec7b2d99f2f |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/8b52c68072bb71f572c5e5eba7d033fabc1f2ba2 |     
 microblaze  |          chawan-0.5.4          | NOK | https://autobuild.buildroot.org/results/d691181935fca035421a77d5a21ceee3dcca60eb |     
    i686     |        containerd-2.3.7        | NOK | https://autobuild.buildroot.org/results/9594f945a51fb2438e1a5cbbcf524bedd7a568da |     
  aarch64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/02036a42992bc10a2c395ea16febbf83870f0917 |     
    i686     |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/4d0ed3a2d56aea346ec8e1110f60fd87ff68db02 |     
  aarch64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/6ddf944471046b9d39ebfbc8d7225c8b6a9991a1 |     
   x86_64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/b98cf057b618828fbb47a65b6f209ef6b7300cbf |     
  mips64el   |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/db0d18deb334a61d958befc437da4899c016ff11 |     
  aarch64    |           crun-1.24            | NOK | https://autobuild.buildroot.org/results/5f6df11bfe479d5add643c4c86309949acf7b7d7 |     
  aarch64    |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/9c7bb9001f95b5d7d787df896cb425bae3e504c2 | ORPH
    i686     |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/426f56f7dacef5393f92bfe301ae79f50262ab53 | ORPH
  aarch64    |         dc3dd-7.2.641          | NOK | https://autobuild.buildroot.org/results/e76cd43d8a1b2666dbb7d8e5a25fc3a260a1346a | ORPH
  aarch64    |           dpdk-26.11           | NOK | https://autobuild.buildroot.org/results/9c0f3532a4d59f3072a5d7179332139dd9fc6d3d |     
  mips64el   |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/cfbd3d98b7b4828b2b1f3298e1619bd18ff5332c |     
  aarch64    |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/b0c6a69204fe3e05dcc0107ef9a330e71d4404cb |     
   x86_64    |           dust-1.2.3           | NOK | https://autobuild.buildroot.org/results/4cd0fa7b996f79e670f61b15916b17bac1a3937d | ORPH
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/537e3d8a0bfb861fc8029d186a4f3e0639a5eda5 |     
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/4ca2fff3f30f4eba520927f5070ac2bed60df9c6 |     
  sparc64    |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/c31cc81e44ef7ef4b90d07e763f9646a46665125 |     
  aarch64    |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/4b96d651f517811be086a2eedf9a91aa7832fbd8 |     
    i686     |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/c67aa94f63c068bebdf989f85583f3890e8f8eeb |     
    arm      |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/901f0bccd50e5777f62c7c63018054e4a206afa3 |     
  aarch64    |        fluent-bit-5.1.2        | NOK | https://autobuild.buildroot.org/results/f6f47b9c442df6b0ca5014596a3d54be2d250a29 |     
  sparc64    | fs/f2fs/f2fs.mk:64: /home/a... | NOK | https://autobuild.buildroot.org/results/03213af9016f45f544b98b30756bf337913912d9 |     
   x86_64    | fs/oci/oci.mk:105: /home/au... | NOK | https://autobuild.buildroot.org/results/72b94a87557218805dac9afa7d5f34cb9964c7aa |     
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/18af64384e11f465bd00e338a4e61e3a8e4ee05e | ORPH
powerpc64le  |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/413be7c620e1d285e6d192a17dff9e042169fa73 | ORPH
    arm      |        gst1-imx-0.13.1         | NOK | https://autobuild.buildroot.org/results/8f13fa3db4775d0f34b5caa97581be1df76361ab |     
powerpc64le  |        gst1-shark-0.9.1        | NOK | https://autobuild.buildroot.org/results/c503e272a84e3f554cba900d4b0f1f5b41b6a07b |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/13ce63a6708cc5801f0b26626a792566ec5a74ae |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/12ddcdb56d93de2ae756a87f83121a27771a8a07 |     
   xtensa    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/7ae781de842294270033f26d7b2ec28dbb0269a0 |     
    arm      |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/f0997bd486df7d8faacdaa053183e1f02152f2fe |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/73622f1a32d055755026f35fb4f243aa4f6438a0 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/9d4e8f2b9f0524ad5e5dd38a5453d487ae8f6aed |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/59af83eac7fabde13a8dad1c612ad13aefbe9d27 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/fb11005ae679a7313223c7e4854ab7a5c7215ab3 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/5c5dc578386ebf0dbbc91a0b11b403057303d2e1 |     
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/ad14915c1e604e38d5b388525708d32ab5a71841 | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/4fa255b7e6a7ffbd95a1bed3626bcc3afb684eca | ORPH
  riscv64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/e28ffb28c69a3b0642e0e62d058154661365184f | ORPH
  riscv64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/608c5115fbf2b023427641851c777e08ee307d18 | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/a77e71b966ac5796ae4300e23cf54ac8d1c2a1e8 | ORPH
  aarch64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/4f31ba592cadc68ebccd360580d32429953df966 | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/5b4dbd326c470b716c71c5d7e3b4233b7e6867c5 | ORPH
  riscv64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/56f4ff3b8e535eacdd132424cd8afe3248185261 | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/31a81574cbf4ef272fb79fa35cf786548aa91e27 | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/0b7f42bab313ed1830f3dca84db936b0fcb3bf24 | ORPH
  mips64el   |     host-python-cppy-1.3.1     | NOK | https://autobuild.buildroot.org/results/8e2484e4c3bc69f3409f247c7aa6639d42e611d2 |     
powerpc64le  |  host-python-patch-ng-1.19.1   | NOK | https://autobuild.buildroot.org/results/a825c6c0f78f4a6335ff8b45e75c2409b881175b |     
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/b4341c2e6804cd09c5aea7462cfb8178b59ad0f7 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/9cbc0e2cefbcc12135909468363cb2a84dacd4d8 |     
  aarch64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/e8f207ff09fac78231bb498beb2cdd9cdfb81a18 | ORPH
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/dee8d458acfbd609d4db246a131e74892b39a0c7 |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/d1945b4e24dba08c3e75502272b2ac1c6967b0f8 |     
  aarch64    | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/613ddffebce45ee133a947090d80a498b88dedb9 |     
  mips64el   | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/d4b579f7df53f68907ebdd96f1f8e69dca9b8997 |     
loongarch64  |        iptables-1.8.13         | NOK | https://autobuild.buildroot.org/results/f4234d7a1fd29102157920291f85565ee2701351 | ORPH
  aarch64    |          k3conf-v0.4           | NOK | https://autobuild.buildroot.org/results/b8a9d4d97e10efaedaeb8ffc4cff6f85ca695cf5 |     
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/43f0055d28149503ad9aa9af8fdd8c997cfa6a31 |     
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/da0c36cd4e10be8f418aff6c16ebd2f850701bbb |     
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/28938be06fdeecc12726725de8f73f39049b4ae4 |     
  aarch64    |     libcamera-apps-1.14.0      | NOK | https://autobuild.buildroot.org/results/c57245b0876b03a516102336e1d5ec7c46ff7066 |     
  sparc64    | libcamera-v0.7.2-167-g8fe1f... | NOK | https://autobuild.buildroot.org/results/f4f9f272c18bc48e6e8f15d17e2644c1e73018fe |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/af0977282b4a59312eae92eb752063ceea26fed2 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/f6649197346f21a3f338e4f747b897168ba1bf50 |     
powerpc64le  |        libinput-1.31.3         | NOK | https://autobuild.buildroot.org/results/2a42a96a0a2a62fcd76d9a038b066734abb6d92f | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/bb99c25dd3a1d9d6456f52c6a7c9446ee1d9eed0 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/4c1db2e2a3c5858bd2567c901cf6a4aa93d8d66a | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/050949f8277431f701986bc770778ffd21080b12 | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/62b3bc25e2299724a6c024a849a54caf35e28283 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/86ae0940cd7c44a32bfb81413af13b3ab615cf9d | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/2f94e2a0dc0256f1dfc84a7809fa654cef963c9e | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/cd647f7334b727a0dbab273ad57bcd0b2e639fe9 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/ad9c7f4fa09fc2d38f19a16610586db6a2797397 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/a437afdda01f3ec023fc143ae6f15173149c8283 | ORPH
   mipsel    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/286b6b1b3e8592e3062d3eb804cdb1b2ce719931 | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/f1f81cf71987209a97fc7e553260ceed85bdf1e8 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/3a01b0768854d9f7fefc1975fc9ca7ed75590154 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/a052c825e1b562fa427b246cef7d4cfeb112dc9f | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/881500e0943d2b6229f1946ef43f00c112c6adef | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/28ef9bdb297922f3e1499b949938379700af0ff0 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/5a0b792b71402321fa7f8218dcf070a3baceb103 | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/6c5be6f07dbcc80cf537f8fd89e57456faac775d | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/41f82bd25b9691816ce3d6b1f019d4155a362950 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/7d0b6643a40ce75613af2c489603a903225ced0c | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/848b6b516e2467e3d64946591f932204df866bc5 | ORPH
   x86_64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/065fa2b32a627a32553a40fa1397388954a02a36 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/26422b1dc3cbfcfe2c221048c7dac4cf90ed1790 | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/e9b55325021c4c88cf59f951175b3595f8572814 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/def704122632ccf6bace462c4ecef9f924545af3 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/159b3f03eec3017ecd315f7c2043f968677f3217 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/3dea27f489bdb016c9744506c746e2dd6b599102 | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/2abb3c3d53cd58c1dc978d6c66eb321ae0132ee7 | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/92f34e695376819313021a74f623dfd85d5c287b | ORPH
   mipsel    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/563c73fd7c147b1f8b614587f4f15fbb9fb73489 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/fbc59fd3037880c3fa71a7d6319c7fa74791069c | ORPH
    i686     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/90152a7b56c80c4f7c867c16f2f9ec36fa732f28 | ORPH
    arm      |         libmbim-1.34.0         | NOK | https://autobuild.buildroot.org/results/10651fbd90af17011d73b92034504de60da5f257 |     
powerpc64le  |       libopenssl-3.5.10        | NOK | https://autobuild.buildroot.org/results/1668536c717ed4dcf0a1887234fb2ee8ef42f5b9 |     
  mips64el   |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/e4b2b1e745965f22d82604c5fa3adf179f1ae6e7 | ORPH
  aarch64    |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/e8948589caa8cddf7601cf7603070be0129e63b8 |     
  aarch64    |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/ec0fc27be70130d35f75a963dec4f642fcbcb80a |     
powerpc64le  |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/0bee1a7b1ddbded6d92ab54fbe1b946133e29c3c |     
powerpc64le  |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/175dd5ea873b2622c10b58a9106e3891c93d5df8 |     
    i686     |          linux-7.3.10          | NOK | https://autobuild.buildroot.org/results/70f5fd546f1796c6f78dd1a1177b94527d1bd135 | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/1365a8b3309fdb9d24b78fb5119e849ba72e784c | ORPH
    i686     |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/ee27e0abed47387fed0b8f91b36ecbd43d746c9e | ORPH
   x86_64    |        llama-cpp-b10702        | NOK | https://autobuild.buildroot.org/results/cf0913f72da9a029a07421123ecaf633d8204e36 |     
    arm      |        llama-cpp-b10702        | NOK | https://autobuild.buildroot.org/results/0342cd5915726d77379674936f2e9075a2e9d24a |     
   x86_64    |          ltrace-0.8.1          | NOK | https://autobuild.buildroot.org/results/c740aeb7eb7bc7b7034cc0cfedf73d5aea4fe5f7 | ORPH
    i686     |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/d3e80786360f5d6aa62107fa52a62a5f83514a68 |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/fe289bd47ab17a9af191c6e5d3cd633a3afc3d9f |     
    i686     |      matchbox-fakekey-0.3      | NOK | https://autobuild.buildroot.org/results/a893ddc2ff9ecd1bb302f3af0d790122e95f8763 | ORPH
    arm      |         mbedtls-3.6.7          | NOK | https://autobuild.buildroot.org/results/63b8e2c1407e4cc0f3a174fa597e7f1503da7036 |     
  aarch64    |         mesa3d-26.3.3          | NOK | https://autobuild.buildroot.org/results/4013af520faa5701cf4d93591115b161d3bf6c4f |     
  mips64el   |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/8d291f5e6a4ac8c9549e2a99c0a304b60b450e55 |     
loongarch64  |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/4a41965619c884a6bf1afd80ad2f0172c2d1980c |     
  mips64el   |          neon-0.37.1           | NOK | https://autobuild.buildroot.org/results/59759382562d2bd10599bbdbfb646dd43560ee3b | ORPH
   x86_64    |         netbird-0.81.5         | NOK | https://autobuild.buildroot.org/results/72ad1482865bd8a6e84dd2ca8c013d122986009a |     
 microblaze  |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/3955b64062ceb47083e00bfaf4ea0c397b30c4a4 |     
    hppa     |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/37bf80a15d3000dacc71736c0347c7353c5b73d7 |     
  aarch64    |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/70be29790baead15ba36348edf0565696a41bdee |     
powerpc64le  |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/017122345afa96e04221b267b837dfc0a9b04c02 |     
  riscv64    |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/f105e3f83399e6c65f9e60194164a79a80ab1b55 |     
   x86_64    |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/9701e8ba22743e1dbdb39432cd8f7c831ff240ab |     
  aarch64    |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/1415a6661ce11b6118d3372256541b0c37ef4999 |     
  mips64el   |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/300f8d82d9d529672b469c1c01d20ebcd70af649 |     
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/fd03e6784098bad02315e064f0a232e6ff8eaab3 | ORPH
  aarch64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/553112b5e21cbd8aebfe7061fc363bce2ffd5b44 | ORPH
    arm      |         opendoas-6.8.2         | NOK | https://autobuild.buildroot.org/results/c68fc45844fcebad92d79d521abb82a28a9fc85e |     
powerpc64le  |          p7zip-17.06           | NOK | https://autobuild.buildroot.org/results/86d62c94e3ff1b54735a0be636d7919c2d04e74c |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/01d3b90e025521baa6666fd0a1d97e43d660755c |     
    arm      |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/22a358290d054bebc3695128b9a95c11984cae0a |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/20474248b257a8971dfd3e24e3b73fd322aaa47e |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/72a6782179934438915977086b4da85485ed9379 |     
    i686     |    passt-2026_07_28.f8df3f1    | NOK | https://autobuild.buildroot.org/results/56966c6f193dac45798b0d4cb2db2f3820107448 | ORPH
powerpc64le  |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/175d5e3f3493cdb3658fd0a0c6dc323a44005efe |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/6c4019e30b58657a82cfcf0488de4936db46831e |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/c165b561468e1e22a443ac3d2a4f2bc8cfe61f00 |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/8e4d955e7f1cbf461e5d1db5d70b72bc641a6d25 |     
    m68k     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/b5119d3406c40b2127ac1f97ed353b041e6129e0 |     
    i686     |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/18f6d498a7a97f4ca01ff4d907a483993c9ab8c9 | ORPH
    i686     |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/a1aad8c60f2785219e0b1041f7512de4b8233889 | ORPH
powerpc64le  |    python-autobahn-26.11.2     | NOK | https://autobuild.buildroot.org/results/00a99bbfbcd18c70bfe6fd4170ebcc347b38f282 |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/239dea784deb6c3becc2de4c1ff36611276b0c07 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/ed21374b4cf2beb6fef2bd257870c5e3f4c7b710 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/4286021e3425249819846801cbe97da1b5f9d5b4 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/4ab68d828cd70ca1e0b6df088c11b46c1330dc56 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/1f73b3bfa868c7f4b804c2fde0eb3a38139bd791 |     
   x86_64    |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/288d6f22c044ee2b547bfea034d216a3dec8933a |     
powerpc64le  |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/46734ac19a89938a78a3c5f0e0ef994aacfaddda |     
  sparc64    | python-farama-notifications... | NOK | https://autobuild.buildroot.org/results/6a4eb19b503bb38b53b502147ce94d6aa82a775a |     
  mips64el   |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/a700d451159987239e3f69ee5b450f4836c7f666 |     
   sparc     |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/67cfea05d74963d1f0cef21ed2e2b1a5c76b35d2 |     
  mips64el   |     python-mimeparse-2.0.0     | NOK | https://autobuild.buildroot.org/results/147651f115a0fe1f792f7a9309580bba2d6aec6b |     
    i686     |     python-mimeparse-2.0.0     | NOK | https://autobuild.buildroot.org/results/5b1044e887bb62b434b3d409f6c6172dc07b6e9b |     
   x86_64    |      python-pathpy-12.5.0      | NOK | https://autobuild.buildroot.org/results/433769ff32cc090bbde3248c515bc8889521d4ed |     
    arm      |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/8b64931c8950af7d1076b052e7717facdcb793bf |     
    i686     |      python-pynacl-1.6.2       | NOK | https://autobuild.buildroot.org/results/e900c6202e405037c84325b54e82d404c3df39db |     
  aarch64    |    python-pyrsistent-0.20.0    | NOK | https://autobuild.buildroot.org/results/f84327d2a244f9bfbf181bd0196341fa0ecddac6 |     
powerpc64le  |     python-reedsolo-2.0.13     | NOK | https://autobuild.buildroot.org/results/6ca1ec793c4102d67635c2efa78ba084bc7da014 |     
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/69b1ddb80952ee2dbd19134b8a3933b670a09048 |     
powerpc64le  | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/33d869862788a96105106f8ac096d0b928abc933 |     
  mips64el   |         python3-3.15.3         | NOK | https://autobuild.buildroot.org/results/f473485cd3ffb2cf2933d6823e9e15c25c878d22 |     
  mips64el   |       resiprocate-1.14.0       | NOK | https://autobuild.buildroot.org/results/92063c8e0d45c4556aa7174841c1b4b29b38e325 | ORPH
    i686     | rtl8821au-3eee07cb78dd0bc9a... | NOK | https://autobuild.buildroot.org/results/945a14efd5ef44f797b28be5740e27c23607e274 |     
   x86_64    |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/7466fca80f177e234ba962f01edbde105ed36f2d |     
powerpc64le  |          s6-2.13.1.0           | NOK | https://autobuild.buildroot.org/results/ab3bfb3546cf2a248ca7c4feed8f4cc18d264070 |     
    mips     |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/7cc0da762d8409ec3433fbf58e9dc4b75748bc9a |     
  aarch64    |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/12107e2ccbf55024ea63c6dd8c9cb00681a42e7f |     
  aarch64    |    sp-oops-extract-0.0.7-1     | NOK | https://autobuild.buildroot.org/results/5b9ad4d16ccaad85b09b41dbdd374b00b9ba6cad |     
powerpc64le  |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/bcc344f0fbc3fb25055d8fda78a0d37ee7b6d618 |     
   x86_64    |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/c7a4d10dc07373ba21bbaa453890b4e018e61a68 |     
    i686     |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/06fb71d0eea31e2d4f15b5131836b801b872f0ac |     
    arm      |       tpm2-pkcs11-1.10.1       | NOK | https://autobuild.buildroot.org/results/4f72d0e083342e122a74a1d0347dd3c91bdcf3d4 |     
  mips64el   |         tpm2-tss-4.2.3         | NOK | https://autobuild.buildroot.org/results/ae7c6539a01868f0b43b88a4437a344fcae91940 | ORPH
   x86_64    |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/fdc1e2e80c17ad5929af6e23d1aaf2fe47d473a9 | ORPH
  powerpc    |         uclibc-1.0.61          | NOK | https://autobuild.buildroot.org/results/a7aaa0daee3d1d8789bb4c1919a4a98cdec51177 |     
    arm      |         uclibc-1.0.61          | NOK | https://autobuild.buildroot.org/results/3b08fa72c567567a76f66e88807e7a277cd63d50 |     
powerpc64le  | uclibc-ng-test-9f3ae35faad8... | NOK | https://autobuild.buildroot.org/results/eb4d100a07b92b805903e30f05101b3de58baa16 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/7a539ef7f2410e1b54b2b21af43c574f83d4e99c |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/f6a3ce9782be3838c639b60568e5a5fc78b0ede2 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/aafb976ad7bc4a4af62e42bcb2f2a09c46b54d4b |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/a6faebce6be02fb9c7003aff75a33d3e01e4e42d |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/f793fe86f1047e1cb7360dc5f62873201d090f0b |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/f1b01cd1de857810fd47e47a21935820aa8368bb |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/9075d1d9a6ec4f0208014b25e2487664c274b58d |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/4057d36e7523453e18d4b04ef99e3721587b2bf6 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/4da6eeecb6af093fe3c93eaa10bf61f58105e95a |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/b50bc8943ba721ec5297ee4d742f0204155a5289 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/e9b3f2adf0867a53e6c57b8fa185c019268a5f2e |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/943b60b1f410ee5b772462c7b72a044f6db010d8 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/2ee498c5e3f9e29f305bdd88914a41460d62b1bb |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/2fccc556abf8985317f255a5347a9ed6daf6da95 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/65bb10a57b8c6ae4a9a1a3eb63b0c36e7d2faf84 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/cf09e6e1b6656cc7d76d9fd3626d08d68b743055 |     
   x86_64    |       util-linux-2.42.4        | NOK | https://autobuild.buildroot.org/results/90423f3ff583b0f24ed51cdf7e92f99901100e56 |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/6cf679dbac37c6b32c8095e88687cb58c27bad6a | ORPH
    arm      |       vorbis-tools-1.4.3       | NOK | https://autobuild.buildroot.org/results/aa90a92831165b0323d6995d0b46abd29e8b8132 | ORPH
   x86_64    |         wtfutil-0.47.1         | NOK | https://autobuild.buildroot.org/results/f85c38ef4e9e923789bcbed68b3c90f26b1062ec | ORPH
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/c00eea1c24072c0d5f34351e66b4aee9bb96c1e8 |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/87fb04c6433050a7abb51824bae076d9339c8591 |     
  mips64el   |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/0f0c7e6f260c88951f0c4c3325e512f33f90491d | ORPH
  mips64el   |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/135cdcc5c2c0086da31298fc2cc3bb742b01a7ea | ORPH
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/438d6aa94c1cd188e18709836ff5db48b3267189 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

            gdk-pixbuf-2.42.12 | 1 
           libzenoh-pico-1.2.1 | 1 
          ncurses-6.6-20251231 | 1 
            quickjs-2026-06-04 | 1 
                       unknown | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    arm      |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/f7945d9cbec7fb6c564f3fec17657be2b1d9e9bf | ORPH
   x86_64    |      libzenoh-pico-1.2.1       | NOK | https://autobuild.buildroot.org/results/d82a9e11c15d87006ec316c70762f78aed0916fe |     
    arm      |      ncurses-6.6-20251231      | NOK | https://autobuild.buildroot.org/results/c6ae7c1f6c5027f6a021debe01b2c97fee3ec29e | ORPH
  mips64el   |       quickjs-2026-06-04       | NOK | https://autobuild.buildroot.org/results/d8a9ecff8a393b7e45fe9951313bc45560e1448e |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/496de402adaf38b8712aa43cd0f72a91da5200e6 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                 xenomai-3.2.5 | 2 
              host-rust-1.97.1 | 1 
          host-xfsprogs-6.19.0 | 1 
   openvmtools-11.3.5-18557794 | 1 
                    sbctl-0.18 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/037ad8610a1a62a0858b3298d9602ae00045db8d |     
powerpc64le  |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/e25c7b98adc94b68fe777cb1e2e36b04377cf103 | ORPH
    i686     |  openvmtools-11.3.5-18557794   | NOK | https://autobuild.buildroot.org/results/13e5bd7d4aaf663ca54e74845646fe4543f89e73 |     
  mips64el   |           sbctl-0.18           | NOK | https://autobuild.buildroot.org/results/e9134a90e12f7b6dc0d8f229b2d569356fd8d21f | ORPH
    arm      |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/1c58e3c1ad8a5d113b04ef96c10f7787f62e8296 |     
    arm      |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/dec8bb9226c8748fd854e6a98a54912ea14b1383 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

              dropbear-2026.95 | 4 
        host-python-lxml-5.3.0 | 2 
python-remi-2022.7.27-37-g1... | 2 
                       unknown | 2 
                  clamav-1.4.3 | 1 
              e2fsprogs-1.47.2 | 1 
              host-rust-1.82.0 | 1 
 host-softether-4.30-9700-beta | 1 
                libdnet-1.18.0 | 1 
                 libgee-0.20.6 | 1 
     libphidget-2.1.9.20190409 | 1 
                linux-6.12.123 | 1 
        ltp-testsuite-20250130 | 1 
                   perl-5.40.5 | 1 
                    sslh-2.0.1 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
    i686     |          clamav-1.4.3          | NOK | https://autobuild.buildroot.org/results/47e8375e3840c249234addd5857f46103463de5a |     
  mips64el   |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/43deb15d006d00116bc47c1ada4936b4538f7040 |     
  aarch64    |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/56c7e3a255b93384ed3b5fa9cd8f2924daa82b95 |     
   arceb     |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/2a52e7fe1a99ab715b815b5325793c385c75c442 |     
    i686     |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/18eb0d4bfeba638236b229271dde50276ad4bc13 |     
    arm      |        e2fsprogs-1.47.2        | NOK | https://autobuild.buildroot.org/results/4ef395400902938cfd03146df2f7f9436104726d | ORPH
  aarch64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/cb3dc3c459e38cb874d5632c182d2c2cf5855813 |     
   x86_64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/ab1ec36d0f486ecd0288ef613fd7075aabf3347a |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/c13f64cc47e481bf657755fdb415d1b7dcef24e6 |     
    i686     | host-softether-4.30-9700-beta  | NOK | https://autobuild.buildroot.org/results/849b575091c65aef49428e730fed530c6da207ea |     
   s390x     |         libdnet-1.18.0         | NOK | https://autobuild.buildroot.org/results/5f38f42fd8e02bc1fe88839efbcd23db47a4f9d9 | ORPH
   x86_64    |         libgee-0.20.6          | NOK | https://autobuild.buildroot.org/results/e185091dad666f2511367209fdba1cf0bcdfeba7 |     
   x86_64    |   libphidget-2.1.9.20190409    | NOK | https://autobuild.buildroot.org/results/22fa8b46d4af940d59d8e51f0123ad79c341900d |     
    i686     |         linux-6.12.123         | NOK | https://autobuild.buildroot.org/results/c13bfee13c1ba1c203a5341c38f5403487fb44bf | ORPH
powerpc64le  |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/a6fcf54ca3ed4a930e2cf2dc9bcdef93d21eceed |     
    arm      |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/f8d2e05986ae057eb32b4b2fa01a8df21b7aa62c |     
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/024041d9964f2dca170b48c026dce3c339a6b35e |     
  mips64el   | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/e1a72f78d763fb45d7b31e4bed970cdb9f58a128 |     
    arm      |           sslh-2.0.1           | NOK | https://autobuild.buildroot.org/results/e8c9a5d951397f99c0e7aa729f5eb579928d997f | ORPH
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/6457066e7e1c949da0d90fe489e5556ae9fc6ae8 |     
    mips     |            unknown             | NOK | https://autobuild.buildroot.org/results/44a5aad8fa7a4990488adc865058aea6c7ad068a |     
    or1k     |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/51e2f4b12a5adb676ea9105c2c211c317201cd78 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
