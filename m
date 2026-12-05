Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EAC606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 04:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YvPn/8/J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3Ow6589
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F258181F90;
	Sat,  5 Dec 2026 04:34:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nmO2sh225vs1; Sat,  5 Dec 2026 04:34:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A7B4981F72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796445265;
	b=ajMQdxVEwUp7pMekqkOMYtAtg7WIRwSZwLQa25WrXw7gQKVRnX4SqY2bzSMyazDSaWmW
	 VRdca79zV0XguUbsWXT8+eOg+obhN9AUGSfz5AiSWM9WiKZbB0a/ZK2KCucK7pvFuuT87
	 6dlbmVRGOiRvQ1j1JYm7SDdUkiQq6pEx2nhT5k5FTXDenrC5fLGg1HklLnZbQ9sYBjP2K
	 vh/vvGjZd5eEfWF7wBirfaAHGYogynxkL9rGstPWhNbEBMDaMELyYSXzgEZ25iJFVCqeh
	 LibL7gWZz1nLuOGw1ej6ydeyNaT76K4Ea2geK6aes/RH630H0nzquVOb0x0bRj9aghg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796445265;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Fvnd2W767Ue9aiDGDmRutAZs00sVqH+zEsdU5IWR7s0=;
	b=SIOAiTztBeryy00r6JSbN7R9Nndn8JNKTCHQyQt/iiyyGAD7h8EgZVYe2/fy6koRgvYC
	 ZtLTNaB0CwyWrBxMUcJUTx17/ovwWYZwJ2ZlqehPscX+Kt93ANUS+woInkgqMhUYkI/oV
	 E+5xSdLeei7UMrJejc/Zvm+AnVmr93nYMZfKzFS0S5Vk0zrw+TQT1S9JlTTFHQ4etfkOM
	 d6E+vutEfqbRbsM4WSVd3EMqifOXXeq7diqU1uBen9PT6VNNpiSLDxwh0bH02XP8sWH2N
	 lhS9xu3jvP5HC5Q/T2s9l0/NCPCbIKfRisin3Pfjo8ICuvFlspGRE93pij19wMB23yA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3Ow6589;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796445265;
	bh=Fvnd2W767Ue9aiDGDmRutAZs00sVqH+zEsdU5IWR7s0=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YvPn/8/Jwm85GtLR5MOHMk5WSvYwHHNzHCOM/elYjw16sbg4Nyx0ziKLsO++UdBSL
	 Bm82HO9k1VJ+jfc8meWaFBL/K3yI5oKjLC5Np5nH5JiokzBCOKGLaf7FofBTnlFylc
	 Emmq3sBSDSlKAdHXnKbf5OFpUgngw0PdJ25ZU2JQ6Rf/xSJ/YrHK7cWQd3mJ02lmRd
	 fEQ0/4HvsZZSiu6G9aO0c1eteBZjK9AHWwweHpzL+kFT/wZBgJ85OvkWMxSTjVeidK
	 fWgb+zmlivEjJpA6H2NfpOHiWnT3SMFAw6mKRn4D2WZ/TQHb4tGp8ghug5gfodxmLY
	 JxDeunbpxMf4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7B4981F72;
	Sat,  5 Dec 2026 04:34:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CDDF12C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 04:34:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 883A481F72
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 04:34:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x0LjVs26C2xk for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 04:34:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E961E81F6A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=v3Ow6589
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E961E81F6A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 04:34:22 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so11625735e9.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 20:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796445261; x=1797050061; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rQserVJlWOydGTLywMdd5qyLtfwGtYIcSJNxcnADYzA=;
 b=v3Ow6589t/Atho13zoThkA0LkZvNwdd7T/3r0sWMKS3ksvuyVto1aoSh13cZcSsRCW
 1hGfcxZPdql527fqzW6CqmKu3w7Mmz4oBCwbZdmej8wwYhMmEjojQNKUCSHJjzqPJU9R
 DJEVNu0VSyDgDgvARV8WSWyl5P4fdsDlegygPT6tRnurRwG2RHmPAQmlcXF4FYchcHbG
 P5oujvgmOcpB3FDSJakDuOGdQZqj2Fj5Ee4MTJ6ASK+9fsRBm37mgnxE6j8YAw+2l7be
 Agj1b0WCrSGCPDlLtoh7s5c893BmCeEvKacbnhLFvO7KnG2HA1trXRnPgOjeeT76bGb7
 ongA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796445261; x=1797050061;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=rQserVJlWOydGTLywMdd5qyLtfwGtYIcSJNxcnADYzA=;
 b=dhvUpH+S+5ZlMsE47BnDdezwySB2YdbMWQdliOn5VVnpxE9B3Ql5PobrGHMdSYIk5q
 2ajZfMMxBJpQHfkVj9TO9ljGspoOx28cmaNtiZGenQj2I12ZrtTIIkLtMKSCUtDDpIKd
 BTcSsdr3A3rL7KhUTiThIvAXwkFVzj4aj1Z/VdKilg0ldVMG8Nh4IIraox4HqYTmEnHa
 S3qJ/7xg+RCDCTY+eNAiiCfxLjMHrYgRoyxn5Y7oK9sVb1BWcBzI6Q7IZjP4LWgF3Lm9
 zAk2qr0nLFQ9EKbqbAtqJ/SpSqaWmGC+sHIwl7hVufZ3JS7H3hwADZCDHSOMpi1CiRPX
 M4jg==
X-Gm-Message-State: APuU4Z+cc8boXtJYT4EQRRzMvSEX/byUlB90lCiVIMCYSP4daN/qTXPf
 3PYf6jYHkR0njdpxu4RgCcKgZBXUAQpGFqL7G9wVG2USolwk2GCZHuqIPTjA+h3v
X-Gm-Gg: AZFdTZf5I+o+7aVJQmDhv9TR3gdWVz+phoQKb+9ts/av/7knN7khcYQrFbkY+eMT3dN
 InWwyHjMBeptmjPKQA21Shn4xrOL3lYk/SEII1vVXi4ZRvFK7smkmOGzfCYG4zICNgc0Oxr3Fj0
 jtr7MUzEMEJndqokFZcUOHXKDjmRLTTaBDt02hpZn9NvoAjXGpAkEOWI2GPOB0WNHJnoTtNqqVK
 paOhuxa1b8n1In/3qLEvlpNlcfQOsdlgrU6wvnrsnlqzvujLyTnar63Qyv2EMLQNaO+PAwlPbHk
 VFFTLEP9yuPI/2TFR00FHadoCOErLknFi7MNWaVEbWt8Xd9LkbtXwY1n4BYLr+BrR7w3VBJ8g/V
 eYKRfbxHybuscSLimCpoePUVz50HtFJ/0TxaPpjWUjhUn4fBIhcBurM1KLLI3Ai4GFBOGeKzzMb
 OOdXhAgsN2POuJxt5kfUn6BboQVbOKJ83W38YswcwWqHTmeB0sKGBTv3ks3kWD5mRMKdZY0KY+H
 j8aIERks8OIkXpHtm4HV+OTL1vRNCEPEVN1DtlOv5JUoWkrOgsjjvJyl4NezHAVeaHXQEeGtXL1
 KtmlGFqRo35gTLlyrcKG4aH3PdmUBFET
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id
 5b1f17b1804b1-4bbeb8d0df0mr79832305e9.17.1796445260470; 
 Fri, 04 Dec 2026 20:34:20 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285924sm106353315e9.6.2026.12.04.20.34.20
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 20:34:20 -0800 (PST)
Message-ID: <6b13944c.5576de51.ef83a.48b6@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Sat, 05 Dec 2026 04:34:20 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-04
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

Autobuild statistics for 2026-12-04
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  7  |  8  |  0  | 15  |
  2026.08.x  |  5  |  2  |  0  |  7  |
    master   | 31  | 47  |  1  | 79  |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 6 
             host-libbpf-1.6.2 | 3 
             parsec-tool-0.7.0 | 3 
                 glibmm-2.76.0 | 2 
                 haproxy-3.4.8 | 2 
             host-rust-1.100.1 | 2 
               tcf-agent-1.8.0 | 2 
                 uclibc-1.0.60 | 2 
          aardvark-dns-v1.17.1 | 1 
             alsa-lib-1.2.16.1 | 1 
                bpftool-v7.5.0 | 1 
cpuinfo-8a1772a0c5c447df2d1... | 1 
             dahdi-linux-3.3.0 | 1 
        edk2-edk2-stable202608 | 1 
                   eigen-5.0.1 | 1 
firmware-utils-c42a3bc53da8... | 1 
google-breakpad-f49c2f1a202... | 1 
                host-gcc-final | 1 
            igd2-for-linux-2.2 | 1 
jailhouse-e57d1eff6d55aeed5... | 1 
kmsxx-4d2008f5893a5d6ea2b2b... | 1 
                  libbpf-1.6.2 | 1 
                 libjcat-0.2.3 | 1 
           libsoundtouch-2.4.1 | 1 
               linux-pam-1.7.2 | 1 
                    lua-ev-1.5 | 1 
      passt-2026_07_28.f8df3f1 | 1 
                   perl-5.42.3 | 1 
python-remi-2022.7.27-37-g1... | 1 
                rdma-core-62.0 | 1 
         s6-linux-init-1.1.2.1 | 1 
uclibc-ng-test-132c6134d691... | 1 
               valgrind-3.27.1 | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |      aardvark-dns-v1.17.1      | NOK | https://autobuild.buildroot.org/results/8f75ecb93b2adff90ef6df1878b803f326b64a71 | ORPH
powerpc64le  |       alsa-lib-1.2.16.1        | NOK | https://autobuild.buildroot.org/results/64ba1d8e51937a0bee7f36ebf1bc29daea8e94d2 |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/5c4b05dd0b73ce3960588aba704d46c6864b9406 |     
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/b2f8d1962ec4f47f36c04b1351066126f3aa8c4e |     
   x86_64    |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/6a4a12c73da9dbac63decd8096722bd4f5659c00 | ORPH
    i686     |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/fd0326f643d732ed5e270f460e88ade30bd68e61 |     
   x86_64    |          eigen-5.0.1           | NOK | https://autobuild.buildroot.org/results/ee7b93858f76f8573f664932c0c05db9fee7e93f | ORPH
  aarch64    | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/3e05a0b9acac193479bf3428c27498e8effa613d |     
powerpc64le  |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/ee21b5c66ac4102364b4a96fee46915e8dbf68e8 |     
    i686     |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/b90df9cda703ed6f0809e356b91b451bc32688ee |     
    arm      | google-breakpad-f49c2f1a202... | NOK | https://autobuild.buildroot.org/results/4412996b7fb17ff02d7c89a84907d3c7da02ed04 |     
  riscv64    |         haproxy-3.4.8          | NOK | https://autobuild.buildroot.org/results/53b5dba8bb492b0977c8af6d11ddec90a201b53b |     
  mips64el   |         haproxy-3.4.8          | NOK | https://autobuild.buildroot.org/results/12f0a426f2f3104dae768c49f30d23f5dc65ddf9 |     
  mips64el   |         host-gcc-final         | TIM | https://autobuild.buildroot.org/results/3b7a287d8a1c470d7102457cf7862dfff9e46cda |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/9e0167f807ce145babaed6c53853079486c639e3 |     
powerpc64le  |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/93d9a080771cf5e024d111fff3c2ef4d0030e971 |     
   x86_64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/59cd69ac609c96f46770ab6655075e51e8936937 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/aa6f30ec6a3adcc3d7f8850c1cb40197904b30fd |     
  aarch64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/f83c3be81a4078827480b3004577656ec33476fe |     
  mips64el   |       igd2-for-linux-2.2       | NOK | https://autobuild.buildroot.org/results/4c44c46ee55d56fb9353ae3f3dbda5b7524f251a |     
  aarch64    | jailhouse-e57d1eff6d55aeed5... | NOK | https://autobuild.buildroot.org/results/bc8ba5b1371f19c11f25470a08dafdcd60cf0ad7 |     
    i686     | kmsxx-4d2008f5893a5d6ea2b2b... | NOK | https://autobuild.buildroot.org/results/a95941db1eac9c11ada93cd5055bd66f3c3ceba8 | ORPH
  aarch64    |          libbpf-1.6.2          | NOK | https://autobuild.buildroot.org/results/157135a2ad9093e65d8bfa9c1326590043b505ad |     
powerpc64le  |         libjcat-0.2.3          | NOK | https://autobuild.buildroot.org/results/577be269ca160f89645313b7213fedccb9fb2f79 |     
  aarch64    |      libsoundtouch-2.4.1       | NOK | https://autobuild.buildroot.org/results/dfda066c1fdbc48f20ebc6207670770fe7e24060 |     
 microblaze  |        linux-pam-1.7.2         | NOK | https://autobuild.buildroot.org/results/dc354ed232dfb256011ba2c88c2ca6dbaa170a20 | ORPH
    or1k     |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/31ee41967ee1854af9394bbc94f965f61616ba33 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/0f1deb6146a11e65d9c19a02ca5ea8706ce287ae |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/afb9e3697e904e323b5a8882ac63c946c2996c14 |     
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/07d5e8ef71fa8a906343a15ec1e683fbd0159c02 |     
    i686     |    passt-2026_07_28.f8df3f1    | NOK | https://autobuild.buildroot.org/results/57be3195129ab5bbcbee7c1cbb7345362b13857e | ORPH
powerpc64le  |          perl-5.42.3           | NOK | https://autobuild.buildroot.org/results/1f335f6ea961e916a136a406c681212d117d37ba |     
    arm      | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/da28b0ebf57f078c0b1f0d571df65eca0af5f10c |     
    i686     |         rdma-core-62.0         | NOK | https://autobuild.buildroot.org/results/5633afe07909c1e908c810f9537253a1d4f807bb |     
  aarch64    |     s6-linux-init-1.1.2.1      | NOK | https://autobuild.buildroot.org/results/16f5144d9e36d9aab46072711c4e8ad0e45e8691 |     
    arm      |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/94477eedf25e451dfd533e2ad2693cf043a55f7f |     
    i686     |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/eb41026efe6a5844d790e68dd6e0bc23ce1669f3 |     
    or1k     |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/0d1df1ddd05d4060e967e6c5f4eb30e686e83110 |     
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/e2264a00f3fb71247cf583fa32540bc7646790aa |     
  mips64el   | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/a4f42f5b413a042bdb0fe36e3dbe328c8bd53f14 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/e027eab37e272ed0d8e5816bc8cfecc94d5beb8e |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/fdb38ca64f29ca1c424e3c203bb2e8aaa09431ec |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/650f1ab9420d6c447eaea683255b18c5b2404b5e |     
 microblaze  |            unknown             | NOK | https://autobuild.buildroot.org/results/143cb64048a52c097782d15e8adffe532eb97f50 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/4cdff8869b7e48beb9b20298088b8ddee2954208 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/50df04e7a661327e48b48949f37fc81c00d37ef3 |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/1accf96d76aae2514c73a022f48fd98cc4f8946b | ORPH
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/7f0b8b78d0f7dd3284ace13be8fe7c5523f10830 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

             dahdi-linux-3.3.0 | 1 
               libunwind-1.8.3 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/54e2dc076cb53134c3713a759042fcd4b0a50406 | ORPH
  mips64el   |        libunwind-1.8.3         | NOK | https://autobuild.buildroot.org/results/c3a40b35b544bc6cecb2e55bd7b55e0de5c879ed | ORPH


Classification of failures by reason for 2025.02.x
--------------------------------------------------

                cryptopp-8.9.0 | 1 
                   foot-1.16.2 | 1 
               host-attr-2.5.2 | 1 
        host-python-lxml-5.3.0 | 1 
              host-rust-1.82.0 | 1 
                  hwloc-2.11.2 | 1 
                libressl-4.3.2 | 1 
                       unknown | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |         cryptopp-8.9.0         | NOK | https://autobuild.buildroot.org/results/5b34de59ec372830d29ccfaca6161dde37be6cf1 |     
  mips64el   |          foot-1.16.2           | NOK | https://autobuild.buildroot.org/results/b27d40ec73c15ff3bce1650ebcab97be4681a78f | ORPH
  aarch64    |        host-attr-2.5.2         | NOK | https://autobuild.buildroot.org/results/46f5c154de51a1bbca571ad763df534fa3aa7fea |     
   x86_64    |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/4173bf4e5e5fd814afef7ecce8d4d0c76e8be3d6 |     
   x86_64    |        host-rust-1.82.0        | NOK | https://autobuild.buildroot.org/results/3ec73d6e68b2f4d5ee4254f0bc010aaa6f328f8d |     
   x86_64    |          hwloc-2.11.2          | NOK | https://autobuild.buildroot.org/results/01b089c806167b007100c9ba027a5be706a9e19e |     
    arm      |         libressl-4.3.2         | NOK | https://autobuild.buildroot.org/results/ee64416253dbce164e56273051bfa8ea01fdb99c | ORPH
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/e0d574eef9f77dc0bca331d5399e98d4ac8db67f |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
